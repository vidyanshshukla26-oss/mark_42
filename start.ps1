param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Args
)

$ErrorActionPreference = "Stop"

$python = $null

if (Get-Command py -ErrorAction SilentlyContinue) {
    $python = "py"
}
elseif (Get-Command python -ErrorAction SilentlyContinue) {
    $python = "python"
}
elseif (Get-Command python3 -ErrorAction SilentlyContinue) {
    $python = "python3"
}
else {
    throw "Python was not found. Install Python 3.11+ and try again."
}

& $python main.py @Args
