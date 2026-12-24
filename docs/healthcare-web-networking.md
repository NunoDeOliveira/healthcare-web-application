## This file explaind how the network architecture has been designed


### Proposed subnets

To make good use of the IP address range, the network uses **VLSM (Variable Length Subnet Masking)**. This means each subnet gets only the number of IP addresses it really needs, instead of all subnets having the same fixed size. This avoids wasting addresses and keeps the network clean and easy to manage.

The VNet is split into four subnets, each with one purpose:

- **`app-gw-subnet` (/24, 251 IPs):** Hosts the Application Gateway. Microsoft recommended to leave room for autoscaling and future maintenance upgrades. See: [1](https://learn.microsoft.com/en-us/azure/application-gateway/configuration-infrastructure)

- **`app-int-subnet` (/26, 59 IPs):** Used for VNet Integration with the App Service. Microsoft recommends allocating double the IPs of the expected maximum scale, and states that a /26 subnet (64 addresses) covers the maximum scale of a single multitenant App Service plan. See: [2](https://learn.microsoft.com/en-us/azure/app-service/overview-vnet-integration).

- **`pe-subnet` (/28, 11 IPs):** Dedicated to Private Endpoints. The project currently needs only 3 endpoints, and since Azure reserves 5 IPs per subnet, a /29 (8 addresses, 3 usable) would be just enough. However, this leaves no margin to add a new future Private Endpoint. For this reason, a /28 was chosen instead, keeping one spare address for future growth.

- **`backend-subnet` (/28, 11 IPs):** Reserved for internal backend resources. The same logic as `pe-subnet` applies: a slightly bigger subnet than the strict minimum avoids a future resize.


| Subred | CIDR | Range usable | IP addresses |
|---|---|---|---:|
| `app-gw-subnet`  | 10.0.0.0/24  | 10.0.0.4 – 10.0.0.254 | 251 |
| `app-int-subnet` | 10.0.1.0/26  | 10.0.1.4 – 10.0.1.62  |  59 |
| `pe-subnet`      | 10.0.1.64/28 | 10.0.1.68 – 10.0.1.78 |  11 |
| `backend-subnet` | 10.0.1.80/28 | 10.0.1.84 – 10.0.1.94 |  11 |

This design isolates each layer and follows Microsoft’s sizing guidelines.


### References:

- [1] Microsoft. Application Gateway infrastructure configuration. <br>
https://learn.microsoft.com/en-us/azure/application-gateway/configuration-infrastructure

- [2] Microsoft. Integrate your app with an Azure virtual network. <br>
https://learn.microsoft.com/en-us/azure/app-service/overview-vnet-integration


