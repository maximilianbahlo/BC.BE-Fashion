/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138728 "BET FN Collection Line Gr Subp"
{
    Caption = 'Inits';
    DelayedInsert = true;
    PageType = ListPart;
    PopulateAllFields = true;
    SourceTable = "BET FN Collection Line";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Dimension" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Source Typ"; Rec."Source Typ")
                {
                }
                field("Source Code"; Rec."Source Code")
                {
                }
                field("Source Description"; Rec."Source Description")
                {
                }
                field("Target Group"; Rec."Target Group")
                {
                }
                field("Price Level"; Rec."Price Level")
                {
                }
                field("Planed Quantity of Sales"; Rec."Planed Quantity of Sales")
                {
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                }
                field("Profit %"; Rec."Profit %")
                {
                }
                field("Planed Turnover"; Rec."Planed Turnover")
                {
                }
                field("Nos. Items planned"; Rec."Nos. Items planned")
                {
                }
                field("Nos. Colours per Item planned"; Rec."Nos. Colours per Item planned")
                {
                }
                field("Nos. Styles"; Rec."Nos. Styles")
                {
                }
                field("Nos Of Items"; NosOfItems_G)
                {
                    ToolTip = 'Specifies the number of Items.';
                    Caption = 'Nos. created Items';
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 0:0;
                    Editable = false;
                }
                field(Value; Value_G)
                {
                    ToolTip = 'Specifies the Value.';
                    Caption = 'Status';
                    ExtendedDatatype = Ratio;
                }
                field(FDim1; Rec.FDim1)
                {
                    Visible = false;
                }
                field(FDim2; Rec.FDim2)
                {
                    Visible = false;
                }
                field(FDim3; Rec.FDim3)
                {
                    Visible = false;
                }
                field(FDim4; Rec.FDim4)
                {
                    Visible = false;
                }
                field(FDim5; Rec.FDim5)
                {
                    Visible = false;
                }
                field(FDim6; Rec.FDim6)
                {
                    Visible = false;
                }
                field(FDim7; Rec.FDim7)
                {
                    Visible = false;
                }
                field(FDim8; Rec.FDim8)
                {
                    Visible = false;
                }
                field(FDim9; Rec.FDim9)
                {
                    Visible = false;
                }
                field(FDim10; Rec.FDim10)
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Create Item Options")
            {
                Caption = 'Create Item Options';
                ToolTip = 'Create Item Options.';
                Image = NewItem;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateItemOptionsQst: Label 'Create Item Options?';
                begin
                    if not ConfirmManagement.GetResponse(CreateItemOptionsQst, false) then
                        exit;
                    FormCreateItems();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcCreatedItems(Rec, NosOfItems_G, NosOfReleasedItems_G);
        if NosOfItems_G <> 0 then
            Value_G := NosOfReleasedItems_G / NosOfItems_G * 10000
        else
            Value_G := 0;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(Value_G);
    end;

    var
        Value_G: Decimal;
        NosOfItems_G: Integer;
        NosOfReleasedItems_G: Integer;

    /// <summary>
    /// FormCreateItems.
    /// </summary>
    procedure FormCreateItems()
    begin
        Rec.CreateItemDummies(Rec);
    end;
}

