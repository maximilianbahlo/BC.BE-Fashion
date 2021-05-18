/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581073 "BET FN Item Restg From Loc Sub"
{
    Caption = 'Item Restacking Give Away Locations';
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Item Restg From Loc";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field(Address; Rec.Address)
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Address field.';
                }
                field(City; Rec.City)
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the City field.';
                }
                field("Post Code"; Rec."Post Code")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Post Code field.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Country/Region Code field.';
                }
                field("Source Company"; Rec."Source Company")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Company field.';
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Price Group field.';
                }
                field("Maximum Qantity To Give Away"; Rec."Maximum Qantity To Give Away")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Maximum quantity to give away field.';
                }
                field("Quantity to Give Away (calc.)"; Rec."Quantity to Give Away (calc.)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to Give Away (calculated) field.';
                }
                field("Sales Quantity last 10 Days"; Rec."Sales Quantity last 10 Days")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Quantity last 10 Days field.';
                }
                field("Sales Quantity last 20 Days"; Rec."Sales Quantity last 20 Days")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Quantity last 20 Days field.';
                }
                field("Sales Quantity last 30 Days"; Rec."Sales Quantity last 30 Days")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Quantity. last 30 Days field.';
                }
                field("Sales Margin last 30 Days"; Rec."Sales Margin last 30 Days")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Margin last 30 Days field.';
                }
                field("Calculation Date"; Rec."Calculation Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Calculation Date field.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Show sales margin calculation")
            {
                Caption = 'Show sales margin calculation';
                ApplicationArea = All;
                ToolTip = 'Show sales margin calculation.';

                trigger OnAction()
                var
                    BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
                begin
                    Rec.TestField("Location Code");
                    Clear(BETFNItemRestgMgt_LC);
                    if Rec."Calculation Date" <> 0D then
                        BETFNItemRestgMgt_LC.CalculateSalesMargin(Rec, Rec."Calculation Date" - 30, Rec."Calculation Date", true)
                    else
                        BETFNItemRestgMgt_LC.CalculateSalesMargin(Rec, WorkDate() - 30, WorkDate(), true);
                end;
            }
        }
    }
}

