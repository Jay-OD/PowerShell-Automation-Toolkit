# PowerShell-Automation-Toolkit

PowerShell Automation Toolkit is a collection of small pratical scripts designed to automate common IT tasks. These scripts reflect real world responsibilities in IT support, service desk, and junior sysadmin roles. 

I am new to PowerShell automation, and wanted to set myself a challenge that would gain experiance in real world tasks. Instead of simply reading information, I wanted to get hands on experiance as I think it is the best way to learn.

Each script is simple, focused, and built to demonstate automation thinking, troubleshooting skills, and familiarity with Windows systems.

## Overview

This project provides a set of Powershell scripts that automate routine tasks such as system health checks, temporary file clean up, software inventory, service management, and network diagnostics. 

These tasks are commonly performed in IT enviroments and are essential for maintaining system stability and support end users. This toolkit is designed to be easy to understand, easy to run, and easy to extend.

## Project Purpose

The purpose of this project is to demonstrate:

* Practical automation skills
* Understanding of Windows systems
* Ability to streamline repetitive tasks
* Real world IT troubleshooting workflows
* Clear documentation and structered project design

## Script List

All scripts are stored in the scripts directory.

* system-health.ps1
Collects system information including disk usage, memory usage, CPU load, uptime, and Windows version.

* cleanup-temp.ps1
Removes temporary files from Windows and user directories to improve performance and free disk space.

* installed-software.ps1
Generates a list of installed applications and exports the results to a CSV file for auditing or troubleshooting.

* restart-service.ps1
Checks the status of a specified Windows service and restarts if required.

* network-dianostics.ps1
Runs basic network tests including ping, tracert, DNS lookup and adapter infomation.

## Real World Use Cases

* Diagnosing slow or unresponsive machines
* Preparing systems for troubleshooting
* Performing software audits
* Fixing print spooler and update service issues
* Investigating network connectivity problems
* Supporting remote users and devices
* Automating repetive daily tasks 

PowerShell can also run commands on remote machines, allowing these scripts to scale across multiple devices in a domain enviroment.

## Future Development

* Add remote execution support
* Add Active Directory automation scripts
* Add Microsoft 365 and Azure automation examples
* Add log collection and event viewer tools
* Expand documentation with examples and screenshots
