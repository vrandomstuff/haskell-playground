set dotenv-load

run year day:
	#!powershell.exe
	$input = "{{year}}day{{day}}input"
	if (!(Test-Path $input)) {
		echo "running curl"
		curl.exe -H "Cookie: session=$env:TOKEN" -H "User-Agent: vtf6259's auto AoC runner (https://github.com/vtf6259/contact-me/issues/new)" "https://adventofcode.com/{{year}}/day/{{day}}/input" -o $input
	}
	Get-Content $input | runghc "{{year}}day{{day}}.hs"
