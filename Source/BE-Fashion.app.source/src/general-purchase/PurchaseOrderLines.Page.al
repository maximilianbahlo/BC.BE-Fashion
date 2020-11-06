/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
page 5232582 "Purchase Order Lines"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 29.04.16  PrevColour_G Code20 -> Code35

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Purchase Order Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Purchase Line";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                IndentationColumn = "No. of Order";
                IndentationControls = "No.", Description;
                ShowAsTree = true;
                ShowCaption = false;
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                    Visible = false;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Visible = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G = FALSE;
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        ShowAsBold_G := Type = Type::" ";
    end;

    trigger OnOpenPage()
    var
        LastLineNo_L: Integer;
    begin
        if DocNo_G <> '' then begin
            PurchaseLine_GT.Reset();
            PurchaseLine_GT.SetRange("Document Type", DocType_G);
            PurchaseLine_GT.SetRange("Document No.", DocNo_G);
            if not PurchaseLine_GT.IsEmpty() then begin
                PurchaseLine_GT.FindSet();
                repeat
                    if PurchaseLine_GT.Colour <> PrevColour_G then begin
                        if TempPurchaseColHdLine_GTT."Line No." <> 0 then begin
                            Rec := TempPurchaseColHdLine_GTT;
                            Insert();
                        end;

                        TempPurchaseColHdLine_GTT.Init();
                        TempPurchaseColHdLine_GTT."Document Type" := PurchaseLine_GT."Document Type";
                        TempPurchaseColHdLine_GTT."Document No." := PurchaseLine_GT."Document No.";

                        TempPurchaseColHdLine_GTT."Line No." := PurchaseLine_GT."Line No." - ((PurchaseLine_GT."Line No." - LastLineNo_L) div 2);

                        TempPurchaseColHdLine_GTT.Type := TempPurchaseColHdLine_GTT.Type::" ";
                        TempPurchaseColHdLine_GTT."No." := PurchaseLine_GT."No.";
                        TempPurchaseColHdLine_GTT.Description := PurchaseLine_GT.Description;
                        TempPurchaseColHdLine_GTT.Colour := PurchaseLine_GT.Colour;
                        TempPurchaseColHdLine_GTT."Colour Description" := PurchaseLine_GT."Colour Description";
                        TempPurchaseColHdLine_GTT."Statistic Colour Code" := PurchaseLine_GT."Statistic Colour Code";  // BEDAV USC 16.10.15
                        TempPurchaseColHdLine_GTT.Quantity := PurchaseLine_GT.Quantity;

                        TempPurchaseColHdLine_GTT."Vendor Item No." := PurchaseLine_GT."Vendor Item No.";
                        TempPurchaseColHdLine_GTT."Item Category Code" := PurchaseLine_GT."Item Category Code";
                        TempPurchaseColHdLine_GTT.Brand := PurchaseLine_GT.Brand;
                        TempPurchaseColHdLine_GTT."Statistic Colour Code" := PurchaseLine_GT."Statistic Colour Code";  // BEDAV USC 16.10.15
                        TempPurchaseColHdLine_GTT."Size Run" := PurchaseLine_GT."Size Run";

                        PrevColour_G := PurchaseLine_GT.Colour;
                    end else
                        TempPurchaseColHdLine_GTT.Quantity := TempPurchaseColHdLine_GTT.Quantity + PurchaseLine_GT.Quantity;

                    Rec := PurchaseLine_GT;
                    "No. of Order" := 1;
                    Insert();

                    LastLineNo_L := PurchaseLine_GT."Line No.";
                until PurchaseLine_GT.Next() = 0;

                if TempPurchaseColHdLine_GTT."Line No." <> 0 then begin
                    Rec := TempPurchaseColHdLine_GTT;
                    if Insert() then;
                end;

            end;
        end;
    end;

    var
        PurchaseLine_GT: Record "Purchase Line";
        TempPurchaseColHdLine_GTT: Record "Purchase Line" temporary;
        [InDataSet]
        DocType_G: Integer;
        DocNo_G: Code[20];
        PrevColour_G: Code[35];
        [InDataSet]
        ShowAsBold_G: Boolean;

    [Scope('OnPrem')]
    procedure SetDocNo(DocType_P: Integer; DocNo_P: Code[20])
    begin
        DocType_G := DocType_P;
        DocNo_G := DocNo_P;
    end;
}

