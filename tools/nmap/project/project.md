# Project Directives and Objectives

Nmap is an extensive network reconnaissance tool, encompassing a wide range of techniques for host discovery, port scanning, and service identification. Given the breadth of the subject, and following the principles of **spiral learning**, this project will be developed incrementally, with additional objectives and practical implementations introduced as my understanding of the tool and its underlying networking concepts evolves.

## 1. Live Host Discovery

The first project consists of completing the first two rooms of the [TryHackMe Nmap module](https://tryhackme.com/module/nmap), focusing on host discovery techniques.

The objective is to understand how Nmap identifies active hosts within a network, exploring the different probing techniques available and the underlying networking mechanisms that make host discovery possible.

## 2. Basic Port Scanning

The second project consists of completing the Basic Port Scans room within the [TryHackMe Nmap module](https://tryhackme.com/module/nmap).

The objective is to understand how Nmap identifies open, closed, and filtered ports, exploring fundamental TCP scanning techniques and the mechanisms behind them.

Particular attention will be given to understanding TCP connection establishment and the differences between TCP Connect scans and SYN scans.

## 3. Developing a Simple TCP Port Scanner

The third and final project planned for 2026 consists of developing a simple TCP port scanner using **[LANGUAGE TO BE DEFINED]**.

The objective is to implement a basic scanner capable of reproducing the fundamental behavior of an Nmap TCP Connect scan, using the programming language's networking capabilities to establish connections and identify accessible TCP ports.

The implementation should initially focus on:
- Accepting an IP address or hostname as input.
- Allowing the specification of a port range.
- Attempting TCP connections to the specified ports.
- Identifying and reporting open ports.
- Implementing connection timeouts and basic error handling.

Further improvements, such as concurrent scanning, service identification, and banner grabbing, may be introduced in subsequent iterations.