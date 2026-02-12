/// <summary>
/// [advice]
/// Modules: 
/// </summary>
query 5407560 "BET FN Pstd Advc Whse Rcpt No"
{
    // Verwendung Avise

    Caption = 'PostedAdv. Per PostedWhsRecNo';
    Access = Public;
    Permissions = tabledata "Posted Whse. Receipt Line" = r;

    elements
    {
        dataitem(Posted_Whse_Receipt_Line; "Posted Whse. Receipt Line")
        {
            filter(PostedWhsRecNo_Filter; "No.")
            {
            }
            filter(PostedWhsRecSourceType_Filter; "Source Type")
            {
            }
            column(Source_No; "Source No.")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
        }
    }
}

