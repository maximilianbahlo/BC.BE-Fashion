/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
page 5079268 "BET FN Shipping Costs"
{
    ApplicationArea = All;
    Caption = 'Shipping Costs';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Shipping Cost";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Type of Calculation"; "Type of Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Calculation.';
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Unit"; "Shipping Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Unit.';
                }
                field("Country Code"; "Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Code.';
                }
                field("Weightto/Volumeto/No.ofShUnit"; "Weightto/Volumeto/No.ofShUnit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weightto/Volumeto/No.ofShUnit.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field(Costs; Costs)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Costs.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Inland/Abroad"; "Inland/Abroad")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inland/Abroad.';
                }
            }
        }
    }

    actions
    {
    }
}

