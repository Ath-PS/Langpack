# A list of input locales can be found here: https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/default-input-locales-for-windows-language-packs?view=windows-11#input-locales
$InputlocaleRegion = "nl-BE"

# Geographical ID we want to set. GeoID can be found here: https://learn.microsoft.com/en-us/windows/win32/intl/table-of-geographical-locations
$geoId = "21"

# adding the input locale language to the preferred language list, and make it as the first of the list. 
Set-WinUserLanguageList -LanguageList $InputlocaleRegion -Force

# Set Win Home Location, sets the home location setting for the current user. This is for Region location 
Set-WinHomeLocation -GeoId $geoId

# Set Culture, sets the user culture for the current user account. This is for Region format
Set-Culture -CultureInfo $InputlocaleRegion

#Only needed If you run this script as System Context, copy user international settings to system, so welcome screen, and all new user profile will use the same language settings
Copy-UserInternationalSettingsToSystem -WelcomeScreen $True -NewUser $True