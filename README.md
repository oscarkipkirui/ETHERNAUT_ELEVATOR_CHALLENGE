# Elevator Hack – Ethernaut Level Solution (Foundry)

This repository contains the exploit contract and deployment script used to solve the
**Elevator** challenge from Ethernaut.  
The vulnerability relies on the Elevator contract trusting an external caller to return
a value for `isLastFloor()`.  
By manipulating the return value, we trick the contract into setting `top = true`.

This project is built with **Foundry** and demonstrates:

- Interface spoofing
- Return‑value manipulation
- Multi‑call logic attacks
- Production‑ready Foundry scripting

---

## 📁 Project Structure
