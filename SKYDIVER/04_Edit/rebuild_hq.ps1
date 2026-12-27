param([string]$FFmpeg='ffmpeg',[string]$FFprobe='ffprobe')
$ErrorActionPreference='Stop'
$editdir=$PSScriptRoot
$root=Split-Path -Parent $editdir
$work=Join-Path $editdir '_hq_build'
New-Item -ItemType Directory -Force -Path $work | Out-Null
$lines=@()
foreach($e in (Import-Csv -LiteralPath (Join-Path $editdir 'edit_v3.csv'))){
    $source=Join-Path $root ('03_Original_Clips\'+$e.source)
    $start=[double]$e.start_seconds
    $len=[double]$e.end_seconds-$start
    $speed=[double]$e.speed
    $dur=$len/[Math]::Abs($speed)
    $vf='scale=848:480:flags=lanczos,setsar=1,fps=24'
    $af='aresample=44100'
    if($speed -lt 0){$m=[Math]::Abs($speed);$vf="reverse,setpts=PTS/$m,"+$vf;$af="areverse,atempo=2,atempo=$($m/2),volume=0.60,"+$af}
    if($e.notes -eq 'fade to black'){$vf+=',fade=t=out:st=22.6:d=0.22';$af+=',afade=t=in:d=0.025,afade=t=out:st=22.3:d=0.5'}
    else{$af+=",afade=t=in:d=0.015,afade=t=out:st=$([Math]::Max(0,$dur-0.025)):d=0.025"}
    $name='hq_{0:D2}.mp4' -f [int]$e.segment
    $dst=Join-Path $work $name
    & $FFmpeg -nostdin -hide_banner -loglevel error -y -ss $start -t $len -i $source -map 0:v:0 -map 0:a:0 -vf $vf -af $af -c:v libx264 -preset fast -crf 16 -profile:v high -level 3.1 -pix_fmt yuv420p -c:a aac -b:a 192k -ar 44100 -ac 2 -threads 4 -shortest -movflags +faststart $dst
    if($LASTEXITCODE -ne 0){throw "Failed segment $($e.segment)"}
    $lines+="file '$name'"
    Write-Output ("Encoded segment "+$e.segment+" "+$e.source)
}
$concat=Join-Path $work 'concat.txt'
$lines|Set-Content -Encoding ascii $concat
$output=Join-Path $editdir 'SKYDIVER_RoughCut_V3_HQ.mp4'
& $FFmpeg -nostdin -hide_banner -loglevel error -y -f concat -safe 0 -i $concat -c copy -movflags +faststart $output
if($LASTEXITCODE -ne 0){throw 'Concat failed'}
& $FFprobe -v error -show_entries format=duration,size:stream=codec_name,width,height,r_frame_rate -of json $output

