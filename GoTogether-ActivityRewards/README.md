## Table of Contents

1. [Overview](#overview)
2. [Repository Structure](#repository-structure)
3. [Getting Started](#getting-started)

## Overview

## Repository Structure
```

README.md (this file)
```

## Getting Started
1. Install GO

On Mac:
```
brew install go
```

2. Install Swaggo API
```
go install github.com/swaggo/swag/cmd/swag@latest
```

3. Make sure your GO Path is on the PATH environment variable
```
nano/vim .zshrc
```
and add
```
export PATH=$(go env GOPATH)/bin:$PATH
```

4. Ensure services' docs are updated then run the service locally
```
swag init
go run .
```

5. Head to swagger documentations for testing!
- activity-service: [http://localhost:5002/swagger/index.html](http://localhost:5002/swagger/index.html)
- point-reward-service: [http://localhost:5003/swagger/index.html](http://localhost:5003/swagger/index.html)

## For Adrian
API paths:
- activity-service
    - activity: `/api/v1/activity`
    - user-activity: `/api/v1/user-activity`
- reward-service
    - point-reward: `/api/v1/reward`
    - user-point-reward: `/api/v1/user-reward`
- documentation
    - `/swagger/index.html` - expose in dev please



