page 5079350 "Stocktaking Depreciation List"
{
    Caption = 'Stocktaking  Depreciation List';
    CardPageID = "Stocktaking Depreciation Card";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "Stocktaking Depreciation";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                }
                field(Status; Status)
                {
                }
                field("Calculation Base"; "Calculation Base")
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Divisions"; "No. of Divisions")
                {
                }
                field("Number of Item Categories"; "Number of Item Categories")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Value before Depreciation"; "Value before Depreciation")
                {
                }
                field("Value after Depreciation"; "Value after Depreciation")
                {
                }
                field("Depreciation Amount"; "Depreciation Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

