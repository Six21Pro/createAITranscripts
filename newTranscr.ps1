$folder = "C:\Users\cwhistler\Videos"
#$pythonScript = "C:\path\to\removeFromTran.py"

# Loop through every MP4 file in the folder
Get-ChildItem $folder -Filter *.mp4 | ForEach-Object {
    $video = $_.FullName
    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($video)
    
    # Prompt user for the exact transcript filename
    $transcriptName = Read-Host "Enter the filename for the transcript of '$($baseName)' (including .txt extension)"
    $transcript = Join-Path $folder $transcriptName

    Write-Host "Transcribing $video -> $transcript..."
    
    # Run Whisper
    whisper $video --model base --task transcribe > $transcript

    Write-Host "Cleaning transcript (overwriting original)..."
    
    # Run Python script on the transcript, overwriting the same file
    python removeFromTran.py $transcript 
}