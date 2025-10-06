# Install winget apps
winget import win/winget-packages.json

######################################################

# Debloat Windows
# (very aggressive debloat, adjust if needed)

# Get-AppxPackage -AllUsers | Remove-AppxPackage
# Disable-WindowsOptionalFeature -Online -FeatureName "WindowsMediaPlayer" -NoRestart
# Disable-WindowsOptionalFeature -Online -FeatureName "Printing-PrintToPDFServices-Features" -NoRestart

# Remove specific known bloat
# Get-AppxPackage -AllUsers -Name "Microsoft.Xbox*" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.Microsoft3DViewer" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.MicrosoftOfficeHub" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.SkypeApp" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.GetHelp" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.Getstarted" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.MicrosoftSolitaireCollection" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.MixedReality.Portal" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.OneConnect" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.People" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.Wallet" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.WindowsAlarms" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.WindowsFeedbackHub" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.WindowsMaps" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.ZuneMusic" | Remove-AppxPackage
# Get-AppxPackage -AllUsers -Name "Microsoft.ZuneVideo" | Remove-AppxPackage


# Add more debloat options here...

######################################################

# Install WSL & Arch (manual step here — automateable)
# Install Arch WSL image (if using prebaked one)

winget install --id Microsoft.WSL
wsl --install --no-launch
wsl --import Arch C:\WSL\Arch path-to-arch-wsl-image.tar.gz

# Otherwise:
# Use wsldl or arch-wsl github project to generate image

# Enter Arch WSL:
wsl -d Arch