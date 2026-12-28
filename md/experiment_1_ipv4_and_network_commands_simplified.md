# Exp 01 · IPv4 & Basic Network Commands

**Status:** Published · **Module Outcome:** M1.01 (CO1) · **Duration:** 3 periods

> **Lab Safety Rule:** Run these commands **only** on your assigned lab computer and assigned target inside the lab network (`192.168.56.0/24`). Do not scan other computers or outside networks.

---

## Part A: Pre-Lab Tutorial (Read First)

A **network** connects computers so they can send small chunks of data called **packets**. To send a packet, your computer needs to know a few basic things:

| Term | Simple Meaning | Everyday Analogy |
| :--- | :--- | :--- |
| **IPv4 Address** | Four numbers (`0–255`), like `192.168.56.10` | Your house address |
| **Netmask / `/24`** | Shows which part of the IP is the network (`255.255.255.0` = `/24`) | The street name |
| **Interface** | Your network card/port (e.g., `enp0s8`, `eth0`) | The front door |
| **Default Gateway** | The router that sends packets to other networks | The local post office |
| **DNS Server** | Turns website names (`example.com`) into IP addresses | A phone book |
| **Port** | A number for one app/service (e.g., `80` = web, `22` = SSH) | A room inside the house |
| **Hop** | One router a packet passes through | A sorting office |

### Quick Command Cheat Sheet

| What you want to do | Linux Command | Windows Equivalent |
| :--- | :--- | :--- |
| See your IP address | `ifconfig` | `ipconfig` |
| See your default gateway | `route -n` | `route print` |
| See your DNS server | `cat /etc/resolv.conf` | `ipconfig /all` |
| Test if a machine responds | `ping -c 3 <IP>` | `ping <IP>` |
| See open/listening ports | `sudo netstat -tulpn` | `netstat -ano` |
| Trace the path to a host | `traceroute <IP or name>` | `tracert <IP or name>` |

> **Remember:** `ifconfig` does **not** show the default gateway. Always use `route -n` for the gateway.

### Safe Warmup (Run Before Starting)
`127.0.0.1` always means **your own computer** (loopback). Testing it never leaves your machine:

```bash
ifconfig lo
ping -c 2 127.0.0.1
```

**Quick Check:**
1. Does `192.168.56.10/24` belong to the same network as `192.168.56.20/24`? *(Yes — the first three numbers match.)*
2. What does `-c 3` do in `ping -c 3`? *(It stops after sending 3 pings.)*
3. If `ping 192.168.56.20` works, but `ping example.com` fails, what should you check? *(DNS settings in `/etc/resolv.conf`.)*

---

## Part B: Lab Manual Record

*Write these five sections in your lab manual using **your own** IP addresses and interface names.*

### 1. Experiment Title
**Experiment 1:** IPv4 configuration, gateway, DNS, and basic network commands on Linux.

### 2. Aim
To check and temporarily change the IPv4 address of a Linux computer, and to test connectivity, open ports, and network paths using `ifconfig`, `route`, `netstat`, `ping`, and `traceroute`.

### 3. Procedure

**Step 1: Install tools and check your IP address**
```bash
sudo apt update
sudo apt install -y net-tools traceroute
ifconfig
```
*Note down your lab **interface name** (e.g., `enp0s8`, `eth0`, or `ens33`) and **IPv4 address** (`inet`). Ignore `127.0.0.1` (`lo`).*

**Step 2: Find your Default Gateway and DNS server**
```bash
route -n
cat /etc/resolv.conf
```
* Look for the line starting with `0.0.0.0` in `route -n`. The number under **Gateway** is your default gateway.
* The IP after `nameserver` is your DNS server. *(If it says `127.0.0.53`, run `resolvectl status` to see the real DNS server.)*

**Step 3: Add a temporary IP address, check it, and remove it**
*(Replace `enp0s8` and `192.168.56.110` with your interface name and an unused lab IP.)*
```bash
sudo ifconfig enp0s8:0 192.168.56.110 netmask 255.255.255.0 up
ifconfig enp0s8:0
sudo ifconfig enp0s8:0 down
```

**Step 4: Test connectivity with `ping`**
```bash
ping -c 3 127.0.0.1
ping -c 3 192.168.56.10
ping -c 3 192.168.56.20
ping -c 3 example.com
```

**Step 5: Check listening ports on the target machine**
```bash
sudo netstat -tulpn
```
*(Flags: `t` = TCP, `u` = UDP, `l` = listening, `p` = program, `n` = numbers.)*

**Step 6: Trace the network path**
```bash
traceroute 192.168.56.20
traceroute example.com
```

**Step 7: Test removing and restoring the gateway**
*(Replace `10.0.2.2` with the gateway you found in Step 2.)*
```bash
ping -c 2 8.8.8.8
sudo route del default
ping -c 2 8.8.8.8
sudo route add default gw 10.0.2.2
ping -c 2 8.8.8.8
```

#### Quick Troubleshooting
| Problem | Likely Fix |
| :--- | :--- |
| `Device not found` | Check your actual interface name from Step 1 (`ifconfig`). |
| `Destination Host Unreachable` | Make sure the target VM is turned on and has an IP address. |
| `traceroute` shows `* * *` | A router blocked the reply. This is normal. |
| No internet after Step 7 | Re-run `sudo route add default gw <your-gateway>` or reboot. |

---

### 4. Sample Input & Expected Outputs

| Step | Input Command | Expected Output (Summary) |
| :--- | :--- | :--- |
| 1 | `ifconfig` | Shows interface (e.g., `enp0s8`) with `inet` IP and `255.255.255.0` mask |
| 2 | `route -n` and `cat /etc/resolv.conf` | Gateway listed on `0.0.0.0` line; DNS listed after `nameserver` |
| 3 | `ifconfig enp0s8:0 ... up` / `down` | Temporary IP appears, then disappears |
| 4 | `ping -c 3 192.168.56.20` | `3 received, 0% packet loss` |
| 5 | `sudo netstat -tulpn` | Ports such as `22` (SSH) and `80` (HTTP) show `LISTEN` |
| 6 | `traceroute 192.168.56.20` | `1 hop` (same local network) |
| 7 | `sudo route del default` → `ping 8.8.8.8` | `Network is unreachable`, then works again after restoring |

#### Sample Terminal Output

**Steps 1 & 2:**
```text
$ ifconfig
enp0s8: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.168.56.10  netmask 255.255.255.0  broadcast 192.168.56.255

$ route -n
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
0.0.0.0         10.0.2.2        0.0.0.0         UG    100    0        0 enp0s3
192.168.56.0    0.0.0.0         255.255.255.0   U     0      0        0 enp0s8

$ cat /etc/resolv.conf
nameserver 127.0.0.53
```

**Steps 4, 5, 6 & 7:**
```text
$ ping -c 3 192.168.56.20
64 bytes from 192.168.56.20: icmp_seq=1 ttl=64 time=0.51 ms
3 packets transmitted, 3 received, 0% packet loss

$ sudo netstat -tulpn
Proto Local Address      State   PID/Program name
tcp   0.0.0.0:22         LISTEN  1034/sshd
tcp   0.0.0.0:80         LISTEN  988/apache2

$ traceroute 192.168.56.20
 1  192.168.56.20 (192.168.56.20)  0.48 ms  0.43 ms  0.41 ms

$ sudo route del default
$ ping -c 2 8.8.8.8
connect: Network is unreachable
```

> **Important:** Write your **actual** output from your lab screen in your manual, not the sample numbers above.

---

### 5. Result

**Model Result:**
The IPv4 address, default gateway, and DNS server were identified, and a temporary IP address was successfully added and removed. The assigned target responded to `ping` with `0%` packet loss and was `1` hop away on the same `/24` network. Listening services (`22` and `80`) were viewed using `netstat`. Removing the default route blocked access to external addresses (`8.8.8.8`), confirming the role of the gateway, which was then restored.

**Student Checklist (Include in Your Result):**
- [ ] Pass/Fail status for IP check, temporary IP, `ping`, `netstat`, `traceroute`, and gateway test
- [ ] Your actual IP, gateway, DNS server, and packet loss %
- [ ] Any difference or issue seen (e.g., different interface name or `*` in `traceroute`)
- [ ] Confirmation that your default gateway was restored