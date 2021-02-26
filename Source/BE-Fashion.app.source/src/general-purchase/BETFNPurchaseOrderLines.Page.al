/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
page 5232582 "BET FN Purchase Order Lines"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 29.04.16  PrevColour_G Code20 -> Code35

    ApplicationArea = All;
    UsageCategory = Lists;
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
                IndentationColumn = Rec."BET FN No Of Order";
                IndentationControls = "No.", Description;
                ShowAsTree = true;
                ShowCaption = false;
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
                field("Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("Colour Description"; Rec."BET FN Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Visible = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field(Brand; Rec."BET FN Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Style = Strong;
                    StyleExpr = ShowAsBold_G = FALSE;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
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
        ShowAsBold_G := Rec.Type = Rec.Type::" ";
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
                    if PurchaseLine_GT."BET FN Colour" <> PrevColour_G then begin
                        if TempPurchaseColHdLine_GTT."Line No." <> 0 then begin
                            Rec := TempPurchaseColHdLine_GTT;
                            Rec.Insert();
                        end;

                        TempPurchaseColHdLine_GTT.Init();
                        TempPurchaseColHdLine_GTT."Document Type" := PurchaseLine_GT."Document Type";
                        TempPurchaseColHdLine_GTT."Document No." := PurchaseLine_GT."Document No.";

                        TempPurchaseColHdLine_GTT."Line No." := PurchaseLine_GT."Line No." - ((PurchaseLine_GT."Line No." - LastLineNo_L) div 2);

                        TempPurchaseColHdLine_GTT.Type := TempPurchaseColHdLine_GTT.Type::" ";
                        TempPurchaseColHdLine_GTT."No." := PurchaseLine_GT."No.";
                        TempPurchaseColHdLine_GTT.Description := PurchaseLine_GT.Description;
                        TempPurchaseColHdLine_GTT."BET FN Colour" := PurchaseLine_GT."BET FN Colour";
                        TempPurchaseColHdLine_GTT."BET FN Colour Description" := PurchaseLine_GT."BET FN Colour Description";
                        TempPurchaseColHdLine_GTT."BET FN Statistic Colour Code" := PurchaseLine_GT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                        TempPurchaseColHdLine_GTT.Quantity := PurchaseLine_GT.Quantity;

                        TempPurchaseColHdLine_GTT."Vendor Item No." := PurchaseLine_GT."Vendor Item No.";
                        TempPurchaseColHdLine_GTT."Item Category Code" := PurchaseLine_GT."Item Category Code";
                        TempPurchaseColHdLine_GTT."BET FN Brand" := PurchaseLine_GT."BET FN Brand";
                        TempPurchaseColHdLine_GTT."BET FN Statistic Colour Code" := PurchaseLine_GT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                        TempPurchaseColHdLine_GTT."BET FN Size Run" := PurchaseLine_GT."BET FN Size Run";

                        PrevColour_G := PurchaseLine_GT."BET FN Colour";
                    end else
                        TempPurchaseColHdLine_GTT.Quantity := TempPurchaseColHdLine_GTT.Quantity + PurchaseLine_GT.Quantity;

                    Rec := PurchaseLine_GT;
                    Rec."BET FN No Of Order" := 1;
                    Rec.Insert();

                    LastLineNo_L := PurchaseLine_GT."Line No.";
                until PurchaseLine_GT.Next() = 0;

                if TempPurchaseColHdLine_GTT."Line No." <> 0 then begin
                    Rec := TempPurchaseColHdLine_GTT;
                    if Rec.Insert() then;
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

