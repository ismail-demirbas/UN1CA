# Debloat list for Galaxy Tab A8 (super size limit)

# Google apps
PRODUCT_DEBLOAT+="
priv-app/Velvet
priv-app/Messages
app/YouTube
app/Gmail2
app/Maps
"

# Samsung apps
SYSTEM_DEBLOAT+="
system/priv-app/OneDrive_Samsung_v3
system/priv-app/SamsungSmartSuggestions
system/priv-app/SamsungMessages
system/priv-app/DressRoom
"

# Samsung TTS voices (keep en_US)
SYSTEM_DEBLOAT+="
system/app/SamsungTTSVoice_ru_RU_f00
system/app/SamsungTTSVoice_it_IT_f00
system/app/SamsungTTSVoice_de_DE_f00
system/app/SamsungTTSVoice_fr_FR_f00
system/app/SamsungTTSVoice_pt_BR_f00
system/app/SamsungTTSVoice_es_ES_f00
system/app/SamsungTTSVoice_en_GB_f00
"
