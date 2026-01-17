$envCommand = "c:\Users\ctodo\Documents\face_rec\Scripts\Activate.ps1" 
$backendPath = "C:\Users\ctodo\Documents\face_rec\viva-tours-face-analysis\facial-analysis" 
$backendCommand = "uvicorn api_main:app --host 0.0.0.0 --port 8000" 
$frontendPath = "C:\Users\ctodo\Documents\face_rec\web-app-amusement-park"
$fileSourcePath = "C:\Users\ctodo\Documents\face_rec\web-app-amusement-park-backend"
$frontendCommand = "npm start"


write-host "====Starting backend & frontend ====" -ForegroundColor Cyan

try{
    write-host "Starting backend (Fast API)... " -ForegroundColor Yellow
    Start-Process powershell -ArgumentList "-NoExit","-Command","$envCommand; cd `"$backendPath`"; $backendCommand"
    
    write-host "Starting folderPath (npm)..." -ForegroundColor Yellow
    Start-Process powershell -ArgumentList "-NoExit","-Command","cd `"$fileSourcePath`"; $frontendCommand"

    write-host "Starting frontend (npm)..." -ForegroundColor Yellow
    Start-Process powershell -ArgumentList "-NoExit","-Command","cd `"$frontendPath`"; $frontendCommand"

    write-host "Both services started successfuly!!" -ForegroundColor Green
}catch{
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}