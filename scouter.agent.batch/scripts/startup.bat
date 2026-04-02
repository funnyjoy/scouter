@echo off
setlocal
pushd "%~dp0"
java -Djdk.attach.allowAttachSelf=true --add-opens=java.base/java.lang=ALL-UNNAMED --add-exports=jdk.attach/sun.tools.attach=ALL-UNNAMED -cp .\scouter.agent.batch.jar -Dscouter.config=.\conf\scouter.batch.conf scouter.agent.batch.Main
popd
endlocal
