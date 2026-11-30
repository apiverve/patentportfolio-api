# [Company Patent Portfolio API](https://apiverve.com/marketplace/patentportfolio?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Company Patent Portfolio returns a company&#x27;s US patents in one call: total patents, how many in the last 5 years, first and latest grant dates, its top technology areas (CPC classes) and newest patents. Paid plans add patents per year for 20 years, its top inventors and its most-cited patents. Company names are matched with legal suffixes ignored. Updated weekly from USPTO.

The Company Patent Portfolio API provides a simple, reliable way to integrate company patent portfolio functionality into your applications. Built for developers who need production-ready company patent portfolio capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/patentportfolio?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/patentportfolio?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/patentportfolio)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.CompanyPatentPortfolio)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-patentportfolio/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_patentportfolio)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/patentportfolio)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_patentportfolio)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callCompanyPatentPortfolioAPI() {
    try {
        const params = new URLSearchParams({
            company: 'Nvidia'
        });

        const response = await fetch(`https://api.apiverve.com/v1/patentportfolio?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callCompanyPatentPortfolioAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/patentportfolio?company=Nvidia" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/patentportfolio
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/patentportfolio) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.CompanyPatentPortfolio
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.CompanyPatentPortfolio) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-patentportfolio
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-patentportfolio/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_patentportfolio
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_patentportfolio) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/patentportfolio
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/patentportfolio) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_patentportfolio
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_patentportfolio) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:patentportfolio-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/patentportfolio-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Company Patent Portfolio API](https://apiverve.com/marketplace/patentportfolio?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/patentportfolio](https://docs.apiverve.com/ref/patentportfolio)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Company Patent Portfolio API is commonly used for:

- **Web Applications** - Add company patent portfolio features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with company patent portfolio capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Company Patent Portfolio API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "company": "NVIDIA Corporation",
    "query": "Nvidia",
    "exactMatch": true,
    "assigneeType": "company",
    "country": "US",
    "totalPatents": 6329,
    "patentsLast5Years": 2435,
    "firstPatentDate": "1997-04-08",
    "latestPatentDate": "2026-11-24",
    "patentsByYear": {
      "2007": 107,
      "2008": 175,
      "2009": 271,
      "2010": 229,
      "2011": 263,
      "2012": 263,
      "2013": 286,
      "2014": 338,
      "2015": 325,
      "2016": 350,
      "2017": 277,
      "2018": 197,
      "2019": 166,
      "2020": 158,
      "2021": 205,
      "2022": 213,
      "2023": 370,
      "2024": 414,
      "2025": 561,
      "2026": 877
    },
    "topTechnologies": [
      {
        "cpc": "G06F",
        "title": "Electric digital data processing",
        "patents": 2101
      },
      {
        "cpc": "G06T",
        "title": "Image data processing or generation, in general",
        "patents": 1603
      },
      {
        "cpc": "H04N",
        "title": "Pictorial communication, e.g. television",
        "patents": 334
      },
      {
        "cpc": "H04L",
        "title": "Transmission of digital information, e.g. telegraphic communication",
        "patents": 318
      },
      {
        "cpc": "G09G",
        "title": "Arrangements or circuits for control of indicating devices using static means to present variable information",
        "patents": 254
      },
      {
        "cpc": "G06N",
        "title": "Computing arrangements based on specific computational models",
        "patents": 199
      },
      {
        "cpc": "G06V",
        "title": "Image or video recognition or understanding",
        "patents": 175
      },
      {
        "cpc": "H05K",
        "title": "Printed circuits; casings or constructional details of electric apparatus; manufacture of assemblages of electrical components",
        "patents": 118
      },
      {
        "cpc": "G11C",
        "title": "Static stores",
        "patents": 95
      },
      {
        "cpc": "G01R",
        "title": "Measuring electric variables; measuring magnetic variables",
        "patents": 85
      }
    ],
    "topInventors": [
      {
        "name": "John Erik Lindholm",
        "patents": 125
      },
      {
        "name": "Jan Kautz",
        "patents": 119
      },
      {
        "name": "Henry Packard Moreton",
        "patents": 110
      },
      {
        "name": "Jerome F. Duluk, Jr.",
        "patents": 106
      },
      {
        "name": "Franck R. Diard",
        "patents": 106
      },
      {
        "name": "Samuli Matias Laine",
        "patents": 93
      },
      {
        "name": "David Nister",
        "patents": 92
      },
      {
        "name": "William J. Dally",
        "patents": 89
      },
      {
        "name": "Ziyad S. Hakura",
        "patents": 87
      },
      {
        "name": "David Patrick Luebke",
        "patents": 84
      }
    ],
    "mostCited": [
      {
        "patentNumber": "7805587",
        "title": "Memory addressing controlled by PTE fields",
        "grantDate": "2010-09-28",
        "citedByCount": 427
      },
      {
        "patentNumber": "10891538",
        "title": "Sparse convolutional neural network accelerator",
        "grantDate": "2021-01-12",
        "citedByCount": 345
      },
      {
        "patentNumber": "10528864",
        "title": "Sparse convolutional neural network accelerator",
        "grantDate": "2020-01-07",
        "citedByCount": 324
      },
      {
        "patentNumber": "10860922",
        "title": "Sparse convolutional neural network accelerator",
        "grantDate": "2020-12-08",
        "citedByCount": 317
      },
      {
        "patentNumber": "10885698",
        "title": "Method for programmable timeouts of tree traversal mechanisms in hardware",
        "grantDate": "2021-01-05",
        "citedByCount": 267
      },
      {
        "patentNumber": "8190767",
        "title": "Data structures and state tracking for network protocol processing",
        "grantDate": "2012-05-29",
        "citedByCount": 231
      },
      {
        "patentNumber": "7574274",
        "title": "Method and system for synchronizing audio processing modules",
        "grantDate": "2009-08-11",
        "citedByCount": 200
      },
      {
        "patentNumber": "7170515",
        "title": "Rendering pipeline",
        "grantDate": "2007-01-30",
        "citedByCount": 190
      },
      {
        "patentNumber": "8281067",
        "title": "Disk array controller with reconfigurable data path",
        "grantDate": "2012-10-02",
        "citedByCount": 189
      },
      {
        "patentNumber": "7136953",
        "title": "Apparatus, system, and method for bus link width optimization",
        "grantDate": "2006-11-14",
        "citedByCount": 180
      }
    ],
    "recentPatents": [
      {
        "patentNumber": "12811843",
        "title": "Network fabric link maintenance",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12807190",
        "title": "Techniques for controlling vehicles without over-reliance on vehicle status information",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12807227",
        "title": "Performing autonomous path navigation using deep neural networks",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12807228",
        "title": "Performing autonomous path navigation using deep neural networks",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12808683",
        "title": "Map updates",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12809667",
        "title": "Task execution scheduling",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12809694",
        "title": "Semaphore updating",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12809730",
        "title": "Lane failure repair in a communication interconnect",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12809802",
        "title": "Frame processing",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12809965",
        "title": "Virtualized root of trust in distributed computing system",
        "grantDate": "2026-11-24"
      }
    ],
    "otherMatches": [
      {
        "name": "NVIDIA International, Inc.",
        "patents": 16
      },
      {
        "name": "Nvidia Technology UK Limited",
        "patents": 11
      },
      {
        "name": "NVIDIA U.S. Investment Company",
        "patents": 9
      },
      {
        "name": "NVIDIA Corporaton",
        "patents": 3
      },
      {
        "name": "NVIDIA Technologies, Inc.",
        "patents": 2
      },
      {
        "name": "Nvidia Denmark ApS",
        "patents": 1
      },
      {
        "name": "Nvidia US Investments Co.",
        "patents": 1
      },
      {
        "name": "NVIDIA CORPRATION",
        "patents": 1
      },
      {
        "name": "NVIDIA Coporation",
        "patents": 1
      }
    ],
    "dataAsOf": {
      "patents": "2026-11-24",
      "maintenanceFees": "2026-11-23"
    }
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [Company Patent Portfolio API](https://apiverve.com/marketplace/patentportfolio?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
