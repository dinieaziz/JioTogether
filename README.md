## Table of Contents

1. [Meet the Team](#jiotogether-team)
2. [Overview](#overview)
3. [System Architecture](#system-architecture)
4. [Features](#features)
5. [Demo](#presentation-and-demo)
6. [Repository Structure](#repository-structure)
7. [Getting Started](#getting-started)

## JioTogether Team
<ins>Team 343</ins>
- Pang Zi Jian Adrian 
- Peter Febrianto Afandy
- Muhammad Nur Dinie Bin Aziz 
- Tng Jian Rong 
- Lionel Sim Wei Xian 
- Ryan Lai Wei Shao 

## Overview
Social isolation among seniors is a critical issue impacting their health, well-being, and quality of life, often leading to loneliness and reduced vitality. In response, we present JioTogether, an innovative mobile application designed to rekindle the kampung spirit among seniors by empowering them to participate in and volunteer for a wide range of communal activities organised by local care centers, facilitated using a point-based reward system. By offering engaging activities such as workshops and vibrant cultural celebrations, the app fosters meaningful social interactions, volunteerism and cognitive stimulation to create a supportive and connected community. Moreover, JioTogether streamlines processes for support organizations, offering valuable insights for better planning, enhancing seniors’ well-being and organizational efficiency. With JioTogether, we’re not just addressing social isolation, we’re enhancing digital literacy and creating a dynamic community where seniors can stay engaged, connected, and purposeful every day.

## API PATH
API paths:
- activity-service
    - /api/v1/activity/edit
    - /api/v1/activity/media/*
    - /api/v1/activity/remove
    - /api/v1/activity/search
    - /api/v1/activity/upload
- reward-service
    - /api/v1/reward
    - /api/v1/reward/search
# BELOW NOT WHITELISTED
- user-activity-service
    - /api/v1/user-activity
    - /api/v1/user-activity/cancel
    - /api/v1/user-activity/search
    - /api/v1/user-activity/sign-up
- user-reward-service
    - /api/v1/user-reward
    - /api/v1/user-reward/collect
    - /api/v1/user-reward/redeem
    - /api/v1/user-reward/search
- documentation
    - `/swagger/index.html` - expose in dev please
