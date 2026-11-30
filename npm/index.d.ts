declare module '@apiverve/patentportfolio' {
  export interface patentportfolioOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface patentportfolioResponse {
    status: string;
    error: string | null;
    data: CompanyPatentPortfolioData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface CompanyPatentPortfolioData {
      company:           null | string;
      query:             null | string;
      exactMatch:        boolean | null;
      assigneeType:      null | string;
      country:           null | string;
      totalPatents:      number | null;
      patentsLast5Years: number | null;
      firstPatentDate:   Date | null;
      latestPatentDate:  Date | null;
      patentsByYear:     { [key: string]: number | null };
      topTechnologies:   TopTechnology[];
      topInventors:      OtherMatch[];
      mostCited:         MostCited[];
      recentPatents:     MostCited[];
      otherMatches:      OtherMatch[];
      dataAsOf:          DataAsOf;
  }
  
  interface DataAsOf {
      patents:         Date | null;
      maintenanceFees: Date | null;
  }
  
  interface MostCited {
      patentNumber:  null | string;
      title:         null | string;
      grantDate:     Date | null;
      citedByCount?: number | null;
  }
  
  interface OtherMatch {
      name:    null | string;
      patents: number | null;
  }
  
  interface TopTechnology {
      cpc:     null | string;
      title:   null | string;
      patents: number | null;
  }

  export default class patentportfolioWrapper {
    constructor(options: patentportfolioOptions);

    execute(callback: (error: any, data: patentportfolioResponse | null) => void): Promise<patentportfolioResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: patentportfolioResponse | null) => void): Promise<patentportfolioResponse>;
    execute(query?: Record<string, any>): Promise<patentportfolioResponse>;
  }
}
