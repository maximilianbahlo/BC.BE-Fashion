query 5079201 "BET FN Remove WS CQ Duplicates"
{
    QueryType = Normal;

    elements
    {
        dataitem(BETFNWSChangeQueue; "BET FN WS Change Queue")
        {
            column(TableID; "Table ID")
            {
            }
            column(Code; Code)
            {
            }
            column(Code2; "Code 2")
            {
            }
            column(Code3; "Code 3")
            {
            }
            column(WebshopChannelCode; "Webshop Channel Code")
            {
            }
            column(Skip; Skip)
            {
            }
            column(Processed; Processed)
            {
            }
            column(Count_)
            {
                ColumnFilter = Count_ = FILTER(> 1);
                Method = Count;
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
