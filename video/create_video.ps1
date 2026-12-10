$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $PSScriptRoot 'output'
New-Item -ItemType Directory -Force -Path $out | Out-Null
$ffmpeg = (Get-Command ffmpeg -ErrorAction Stop).Source
$ffprobe = (Get-Command ffprobe -ErrorAction Stop).Source
$hero = Join-Path $PSScriptRoot 'citewise-hero.png'

$segments = @(
  @{ title = 'Citewise'; subtitle = 'Una aplicación RAG con respuestas verificables'; narration = 'Hola. Este es Citewise, una aplicación web creada para demostrar Retrieval-Augmented Generation, o RAG. Su propósito es responder preguntas utilizando una base de conocimiento definida por el usuario y mostrar las fuentes que respaldan cada respuesta.' },
  @{ title = 'El problema'; subtitle = 'Las respuestas sin fuentes son difíciles de validar'; narration = 'Cuando usamos inteligencia artificial de forma tradicional, es posible recibir respuestas que no están sustentadas en los documentos que necesitamos consultar. Esto es especialmente delicado en entornos académicos, administrativos o de atención al usuario, donde la información debe poder comprobarse.' },
  @{ title = '¿Qué hace RAG?'; subtitle = 'Recupera evidencia antes de responder'; narration = 'RAG combina dos pasos. Primero, recupera los fragmentos más relevantes de una colección de documentos. Después, genera o construye una respuesta usando únicamente esa evidencia. Por eso, en lugar de una respuesta opaca, obtenemos una respuesta conectada con su contexto.' },
  @{ title = '1. Cargar conocimiento'; subtitle = 'Archivos de texto y una base local'; narration = 'En Citewise, el usuario comienza cargando archivos de texto. Estos pueden ser apuntes, manuales, políticas internas o material de un curso. La aplicación conserva los documentos personalizados en el almacenamiento local del navegador, sin necesitar una base de datos para la demostración.' },
  @{ title = '2. Recuperar fragmentos'; subtitle = 'Similitud entre la pregunta y cada pasaje'; narration = 'Al enviar una pregunta, Citewise divide los documentos en fragmentos y calcula qué tan relacionados están con la consulta. Selecciona los tres pasajes con mayor coincidencia. Esta etapa se llama recuperación y es la que aporta la evidencia para la siguiente respuesta.' },
  @{ title = '3. Responder con citas'; subtitle = 'Respuesta fundamentada y trazable'; narration = 'La aplicación presenta una respuesta fundamentada y etiquetas de cita con los documentos utilizados. De manera opcional, puede conectarse con Gemini para producir una redacción más natural. Aun así, la instrucción del modelo es responder solamente con el contexto recuperado.' },
  @{ title = 'Publicación y automatización'; subtitle = 'Firebase Hosting + GitHub Actions'; narration = 'El proyecto se publica en Firebase Hosting con el plan gratuito. Cada cambio que llega a la rama principal de GitHub activa un flujo automatizado de despliegue. Así, el repositorio público mantiene el código y Firebase entrega la versión actual de la aplicación en Internet.' },
  @{ title = 'Resultado'; subtitle = 'IA más transparente, útil y verificable'; narration = 'En resumen, Citewise demuestra cómo una aplicación RAG puede convertir documentos en respuestas confiables. Recupera evidencia, muestra las fuentes y ofrece una experiencia simple para el usuario. Gracias por conocer el proyecto.' }
)

Add-Type -AssemblyName System.Speech
$speaker = New-Object System.Speech.Synthesis.SpeechSynthesizer
$speaker.SelectVoice('Microsoft Helena')
$speaker.Rate = 1

$list = @()
for ($i = 0; $i -lt $segments.Count; $i++) {
  $s = $segments[$i]
  $wav = Join-Path $out ('audio-{0:D2}.wav' -f $i)
  $speaker.SetOutputToWaveFile($wav)
  $speaker.Speak($s.narration)
  $speaker.SetOutputToNull()
  $duration = [double](& $ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 $wav)
  $s | Add-Member -NotePropertyName duration -NotePropertyValue $duration
  $png = Join-Path $out ('slide-{0:D2}.png' -f $i)
  Add-Type -AssemblyName System.Drawing
  $canvas = New-Object System.Drawing.Bitmap 1920,1080
  $graphics = [System.Drawing.Graphics]::FromImage($canvas)
  $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  if ($i -eq 0 -or $i -eq ($segments.Count - 1)) {
    $background = [System.Drawing.Image]::FromFile($hero)
    $graphics.DrawImage($background, 0, 0, 1920, 1080)
    $background.Dispose()
  } else {
    $graphics.Clear([System.Drawing.Color]::FromArgb(23, 51, 38))
    $accent = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(52, 100, 70))
    $graphics.FillEllipse($accent, 1260, -160, 700, 700)
    $graphics.FillEllipse($accent, -240, 760, 700, 700)
    $accent.Dispose()
  }
  $panel = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(224, 16, 39, 29))
  $lime = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(200, 255, 56))
  $ivory = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(247, 244, 237))
  $muted = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(211, 225, 211))
  $graphics.FillRectangle($panel, 105, 130, 950, 470)
  $graphics.FillRectangle($lime, 105, 130, 14, 470)
  $titleFont = New-Object System.Drawing.Font('Arial', 60, [System.Drawing.FontStyle]::Bold)
  $subtitleFont = New-Object System.Drawing.Font('Arial', 31, [System.Drawing.FontStyle]::Regular)
  $graphics.DrawString($s.title, $titleFont, $ivory, 155, 220)
  $graphics.DrawString($s.subtitle, $subtitleFont, $muted, (New-Object System.Drawing.RectangleF 155, 335, 810, 150))
  $titleFont.Dispose(); $subtitleFont.Dispose(); $panel.Dispose(); $lime.Dispose(); $ivory.Dispose(); $muted.Dispose()
  $graphics.Dispose()
  $canvas.Save($png, [System.Drawing.Imaging.ImageFormat]::Png)
  $canvas.Dispose()
  $mp4 = Join-Path $out ('segment-{0:D2}.mp4' -f $i)
  & $ffmpeg -y -loop 1 -i $png -i $wav -t $duration -c:v libx264 -preset medium -crf 20 -c:a aac -b:a 192k -pix_fmt yuv420p $mp4 | Out-Null
  $list += "file '$($mp4 -replace '\\','/')'"
}
$speaker.Dispose()
$concat = Join-Path $out 'concat.txt'
[System.IO.File]::WriteAllLines($concat, $list, [System.Text.Encoding]::ASCII)
$final = Join-Path $PSScriptRoot 'Citewise-RAG-explicacion.mp4'
& $ffmpeg -y -f concat -safe 0 -i $concat -c copy -movflags +faststart $final | Out-Null
$seconds = [math]::Round([double](& $ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 $final), 1)
Write-Output "Created: $final ($seconds seconds)"
