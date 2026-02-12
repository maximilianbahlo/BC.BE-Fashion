/// <summary>
/// [pullback]
/// </summary>
query 5594100 "BET FN Location Group Locas"
{
    Access = Public;
    Permissions = tabledata Location = r,
                  tabledata "BET FN Location Assigned" = r;

    elements
    {
        dataitem(Location; Location)
        {
            filter(LocationCode_Filter; "Code")
            {
            }
            filter(Country_Filter; "Country/Region Code")
            {
            }
            filter(Active_Filter; "BET FN Active")
            {
            }
            filter(Shop_Filter; "BET FN Shop")
            {
            }
            filter(LocationPriceGroup_Filter; "BET FN Location Price Group")
            {
            }
            column("Code"; "Code")
            {
            }
            dataitem(Location_assigned; "BET FN Location Assigned")
            {
                DataItemLink = "Location Code" = Location.Code;
                filter(LocationGroup_Filter; "Location Group Code")
                {
                }
                column(Group_Count)
                {
                    Method = Count;
                }
            }
        }
    }
}

