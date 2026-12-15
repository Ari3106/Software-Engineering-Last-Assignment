New-Item -ItemType Directory -Force -Path "question2_datalog/output" | Out-Null
souffle question2_datalog/integer_classifier.dl -D question2_datalog/output
Write-Host "Results written to question2_datalog/output/"
