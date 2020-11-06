/// <summary>
/// [advice]
/// Modules: 
/// </summary>
query 5407560 "PostedAdv. Per PostedWhsRecNo"
{
    // Verwendung Avise

    Caption = 'PostedAdv. Per PostedWhsRecNo';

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

