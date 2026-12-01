# IaC-lab

Terraform-arbeid for hurtigspor 2 og 3 i Infrastructure as Code.

- `backend/`: Azure Storage og Key Vault for Terraform-state.
- `modules/network/`: nettverksmodul med tester, TFLint og Checkov.
- `sjekk.ps1`: lokale kontroller av nettverksmodulen.
- `.github/workflows/test-network.yml`: de samme kontrollene i GitHub Actions.

Kortnavn: `iac7f2`.

State, planfiler og autentiseringsdata skal ikke sjekkes inn.
