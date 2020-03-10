page 5079268 "Shipping Costs"
{
    Caption = 'Shipping Costs';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Shipping Cost";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Type of Calculation"; "Type of Calculation")
                {
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                }
                field("Shipping Unit"; "Shipping Unit")
                {
                }
                field("Country Code"; "Country Code")
                {
                }
                field("Weightto/Volumeto/No.ofShUnit"; "Weightto/Volumeto/No.ofShUnit")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field(Costs; Costs)
                {
                }
                field(Description; Description)
                {
                }
                field("Inland/Abroad"; "Inland/Abroad")
                {
                }
            }
        }
    }

    actions
    {
    }
}

