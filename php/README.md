# Company Patent Portfolio API - PHP Package

Company Patent Portfolio returns a company's US patents in one call: total patents, how many in the last 5 years, first and latest grant dates, its top technology areas (CPC classes) and newest patents. Paid plans add patents per year for 20 years, its top inventors and its most-cited patents. Company names are matched with legal suffixes ignored. Updated weekly from USPTO.

## Installation

Install via Composer:

```bash
composer require apiverve/patentportfolio
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Patentportfolio\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['company' => 'Nvidia']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Patentportfolio\Client;
use APIVerve\Patentportfolio\Exceptions\APIException;
use APIVerve\Patentportfolio\Exceptions\ValidationException;

try {
    $response = $client->execute(['company' => 'Nvidia']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/patentportfolio?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/patentportfolio?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/patentportfolio?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
