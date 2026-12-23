#!/usr/bin/env bash

set -u

CONFIG_DIR="$HOME/.config/waybar"
ENV_FILE="$CONFIG_DIR/weather.env"
SOCKS5_PROXY="${SOCKS5_PROXY:-}"

CITY="${1:-Benokovo}"
API_KEY="${OWM_API_KEY:-}"

if [[ -f "$ENV_FILE" ]]; then
    source "$ENV_FILE"
    API_KEY="${OWM_API_KEY:-$API_KEY}"
fi

error() {
    jq -nc --arg msg "$1" \
        '{text:"󰅚", tooltip:$msg, class:"error"}'
}

curl_weather() {
    local proxy_args=()

    if [[ -n "$SOCKS5_PROXY" ]]; then
        proxy_args=(--proxy "$SOCKS5_PROXY")
    fi

    curl -fsS --max-time 15 "${proxy_args[@]}" "$@"
}

# Иконка по коду погоды OpenWeatherMap
weather_icon() {
    case "$1" in
        2*) echo "󰖓" ;;      # гроза
        3*) echo "󰖗" ;;      # морось
        5*) echo "󰖖" ;;      # дождь
        6*) echo "󰖘" ;;      # снег
        7*) echo "󰖑" ;;      # туман
        800) echo "󰖙" ;;     # ясно
        801|802) echo "󰖕" ;; # переменная облачность
        *) echo "󰖐" ;;       # облачно, пасмурно
    esac
}

if [[ -z "$API_KEY" ]]; then
    error "Не задан API-ключ OpenWeatherMap"
    exit 0
fi

BASE_URL="https://api.openweathermap.org/data/2.5"

# Текущая погода
CURRENT=$(curl_weather -G "$BASE_URL/weather" \
    --data-urlencode "q=$CITY" \
    --data-urlencode "appid=$API_KEY" \
    --data-urlencode "units=metric" \
    --data-urlencode "lang=ru") || {
        error "Ошибка получения текущей погоды"
        exit 0
    }

CODE=$(jq -r '.cod // "unknown"' <<< "$CURRENT")

if [[ "$CODE" != "200" ]]; then
    error "Ошибка OpenWeatherMap: $(jq -r '.message // "Unknown"' <<< "$CURRENT")"
    exit 0
fi

TEMP=$(jq -r '.main.temp | round' <<< "$CURRENT")
WEATHER_ID=$(jq -r '.weather[0].id' <<< "$CURRENT")
CITY_NAME=$(jq -r '.name' <<< "$CURRENT")
TZ_OFFSET=$(jq -r '.timezone' <<< "$CURRENT")

ICON=$(weather_icon "$WEATHER_ID")
TEXT="$ICON ${TEMP}°C"

# Прогноз на 5 дней / 3 часа
FORECAST=$(curl_weather -G "$BASE_URL/forecast" \
    --data-urlencode "q=$CITY" \
    --data-urlencode "appid=$API_KEY" \
    --data-urlencode "units=metric" \
    --data-urlencode "lang=ru") || {
        jq -nc --arg text "$TEXT" \
            '{text:$text, tooltip:"Не удалось получить прогноз на 3 дня"}'
        exit 0
    }

# Проверка прогноза
FORECAST_CODE=$(jq -r '.cod // "unknown"' <<< "$FORECAST")

if [[ "$FORECAST_CODE" != "200" ]]; then
    jq -nc --arg text "$TEXT" \
        '{text:$text, tooltip:"Прогноз временно недоступен"}'
    exit 0
fi

# Группируем прогноз по местным календарным дням
DAYS=$(jq -r '
    .city.timezone as $tz |
    [
        .list[] |
        . + {
            local_date: ((.dt + $tz) | strftime("%Y-%m-%d"))
        }
    ]
    | group_by(.local_date)
    | .[:3]
    | .[]
    | [
        .[0].local_date,
        ([.[].main.temp_min] | min | round),
        ([.[].main.temp_max] | max | round),
        ([.[].pop] | max * 100 | round),
        ([.[].wind.speed] | add / length | . * 10 | round / 10),
        (
          # иконка по дневным интервалам, если они ещё есть
          map(select(.sys.pod == "d")) as $d
          | if ($d | length) > 0 then $d else . end
          | group_by(.weather[0].id)
          | max_by(length)
          | .[0].weather[0].id
        )
    ]
    | @tsv
' <<< "$FORECAST")

# Формируем tooltip
TOOLTIP=" $CITY_NAME"

WEEKDAYS=("Понедельник" "Вторник" "Среда" "Четверг" "Пятница" "Суббота" "Воскресенье")

# Сегодняшняя дата по времени города
TODAY=$(date -u -d "@$(( $(date +%s) + TZ_OFFSET ))" +%F)

while IFS=$'\t' read -r DAY MIN MAX POP WIND WEATHER_ID; do
    [[ -z "$DAY" ]] && continue

    WEEKDAY_NUM=$(date -u -d "$DAY" +%u)
    WEEKDAY="${WEEKDAYS[$((WEEKDAY_NUM - 1))]}"
    [[ "$DAY" == "$TODAY" ]] && WEEKDAY+=", остаток дня"

    DAY_ICON=$(weather_icon "$WEATHER_ID")

    TOOLTIP+=$'\n'
    TOOLTIP+="$DAY_ICON $WEEKDAY ($DAY)"
    TOOLTIP+=$'\n'
    TOOLTIP+="Температура: ${MIN}°C / ${MAX}°C"
    TOOLTIP+=$'\n'
    TOOLTIP+="Вероятность осадков: ${POP}%"
    TOOLTIP+=$'\n'
    TOOLTIP+="Ветер: ${WIND} м/с"
    TOOLTIP+=$'\n'

done <<< "$DAYS"

# Вывод JSON для Waybar
jq -nc \
    --arg text "$TEXT" \
    --arg tooltip "$TOOLTIP" \
    '{text:$text, tooltip:$tooltip, class:"weather"}'