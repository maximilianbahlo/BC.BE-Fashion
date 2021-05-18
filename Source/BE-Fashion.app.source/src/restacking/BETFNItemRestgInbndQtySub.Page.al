/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581076 "BET FN Item Restg InbndQtySub"
{
    Caption = 'Item Restacking Inbound Quantities';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Item Restg Inbound Qty";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Code field.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Description field.';
                }
                field("From Location Code"; Rec."From Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Code field.';
                }
                field("From Source Company"; Rec."From Source Company")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Source Company field.';
                }
                field("From Location Name"; Rec."From Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Name field.';
                }
                field("From Location Address"; Rec."From Location Address")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Address field.';
                }
                field("From Location City"; Rec."From Location City")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location City field.';
                }
                field("From Location Post Code"; Rec."From Location Post Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Post Code field.';
                }
                field("From Location Coun./Reg. Code"; Rec."From Location Coun./Reg. Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Location Country/Region Code field.';
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Code field.';
                }
                field("To Source Company"; Rec."To Source Company")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Source Company field.';
                }
                field("To Location Name"; Rec."To Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Name field.';
                }
                field("To Location Address"; Rec."To Location Address")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Address field.';
                }
                field("To Location City"; Rec."To Location City")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location City field.';
                }
                field("To Location Post Code"; Rec."To Location Post Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Post Code field.';
                }
                field("To Location Coun./Reg. Code"; Rec."To Location Coun./Reg. Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Location Country/Region Code field.';
                }
                field("Quantity to Receive (calc.)"; Rec."Quantity to Receive (calc.)")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to Receive (calculated) field.';
                }
                field("Quantity to Receive"; Rec."Quantity to Receive")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to Receive field.';
                }
                field("To Ignore"; Rec."To Ignore")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Ignore field.';
                }
            }
        }
    }

    actions
    {
    }
}

