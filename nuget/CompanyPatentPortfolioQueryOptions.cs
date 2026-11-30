using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.CompanyPatentPortfolio
{
    /// <summary>
    /// Query options for the Company Patent Portfolio API
    /// </summary>
    public class CompanyPatentPortfolioQueryOptions
    {
        /// <summary>
        /// Company name, for example Nvidia or International Business Machines
        /// </summary>
        [JsonProperty("company")]
        public string Company { get; set; }
    }
}
