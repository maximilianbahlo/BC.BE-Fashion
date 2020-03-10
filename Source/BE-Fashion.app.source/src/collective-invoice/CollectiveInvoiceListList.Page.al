page 5407839 "Collective Invoice List List"
{
    // beterna MTH 11.10.2018 Objekt erstellt

    Caption = 'Collective Invoice Lists';
    CardPageID = "Collective Invoice List Card";
    Editable = false;
    PageType = List;
    SourceTable = "Collective Invoice List Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Association No."; "Association No.")
                {
                }
                field("Date Filter"; "Date Filter")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field(Canceled; Canceled)
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }

    actions
    {
    }
}

