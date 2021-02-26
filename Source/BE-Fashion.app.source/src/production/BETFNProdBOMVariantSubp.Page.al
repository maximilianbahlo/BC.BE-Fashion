/// <summary>
/// [production]
/// Modules: 
/// </summary>
page 5079429 "BET FN Prod BOM Variant Subp"
{
    // beterna MTH 25.07.18 KBS

    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Production BOM No.";
    DelayedInsert = true;
    Editable = false;
    InsertAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    PopulateAllFields = true;
    SaveValues = true;
    SourceTable = "Production BOM Line";

    layout
    {
        area(content)
        {
            repeater(Control5079231)
            {
                ShowCaption = false;
                field(Type; Rec.Type)
                {
                    Tooltip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Model No."; Rec."BET FN Model No")
                {
                    Tooltip = 'Specifies the value of the Model No. field.';
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Model No. 2"; Rec."BET FN Model No 2")
                {
                    Tooltip = 'Specifies the value of the Model No. 2 field.';
                    ApplicationArea = All;
                }
                field("Model Variant"; Rec."BET FN Model Variant")
                {
                    Tooltip = 'Specifies the value of the Model Variant field.';
                    ApplicationArea = All;
                    Caption = 'Model Variant';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Tooltip = 'Specifies the value of the Line No. field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Prod. BOM Line No. Base"; Rec."BET FN Prod BOM Ln No Base")
                {
                    Tooltip = 'Specifies the value of the Prod. BOM Line No. Base field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Model Size Run"; Rec."BET FN Model Size Run")
                {
                    Tooltip = 'Specifies the value of the Model Size Run field.';
                    ApplicationArea = All;
                }
                field("Model Size"; Rec."BET FN Model Size")
                {
                    Tooltip = 'Specifies the value of the Model Size field.';
                    ApplicationArea = All;
                }
                field("Model Colour"; Rec."BET FN Model Colour")
                {
                    Tooltip = 'Specifies the value of the Model Colour field.';
                    ApplicationArea = All;
                }
                field("No."; Rec."No.")
                {
                    Tooltip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                    Lookup = true;
                    LookupPageID = "Item List";
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("No. 2"; Rec."BET FN No 2")
                {
                    Tooltip = 'Specifies the value of the No. 2 field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    Tooltip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Tooltip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                    Caption = 'Component Variant Code';
                    Visible = false;
                }
                field("Ingredient Size Run"; Rec."BET FN Ingredient Size Run")
                {
                    Tooltip = 'Specifies the value of the Ingredient Size Run field.';
                    ApplicationArea = All;
                }
                field("Ingredient Size"; Rec."BET FN Ingredient Size")
                {
                    Tooltip = 'Specifies the value of the Ingredient Size field.';
                    ApplicationArea = All;
                }
                field("Ingredient Colour"; Rec."BET FN Ingredient Colour")
                {
                    Tooltip = 'Specifies the value of the Ingredient Colour field.';
                    ApplicationArea = All;
                }
                field(Position; Rec.Position)
                {
                    Tooltip = 'Specifies the value of the Position field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    Tooltip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Will Be Provided"; Rec."BET FN Will Be Provided")
                {
                    Tooltip = 'Specifies the value of the Will Be Provided field.';
                    ApplicationArea = All;
                }
                field("Ingredient Vendor No."; Rec."BET FN Ingredient Vendor No")
                {
                    Tooltip = 'Specifies the value of the Ingredient Vendor No. field.';
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Ingredient Vendor Item No."; Rec."BET FN Ingredient Vend Item No")
                {
                    Tooltip = 'Specifies the value of the Ingredient Vendor Item No. field.';
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Calculation Formula"; Rec."Calculation Formula")
                {
                    Tooltip = 'Specifies the value of the Calculation Formula field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Length; Rec.Length)
                {
                    Tooltip = 'Specifies the value of the Length field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Width; Rec.Width)
                {
                    Tooltip = 'Specifies the value of the Width field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Depth; Rec.Depth)
                {
                    Tooltip = 'Specifies the value of the Depth field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Weight; Rec.Weight)
                {
                    Tooltip = 'Specifies the value of the Weight field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Quantity per"; Rec."Quantity per")
                {
                    Tooltip = 'Specifies the value of the Quantity per field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Tooltip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                }
                field("Scrap %"; Rec."Scrap %")
                {
                    Tooltip = 'Specifies the value of the Scrap % field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Routing Link Code"; Rec."Routing Link Code")
                {
                    Tooltip = 'Specifies the value of the Routing Link Code field.';
                    ApplicationArea = All;
                }
                field("Position 2"; Rec."Position 2")
                {
                    Tooltip = 'Specifies the value of the Position 2 field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Position 3"; Rec."Position 3")
                {
                    Tooltip = 'Specifies the value of the Position 3 field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    Tooltip = 'Specifies the value of the Starting Date field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    Tooltip = 'Specifies the value of the Ending Date field.';
                    ApplicationArea = All;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Component")
            {
                Caption = '&Component';
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Co&mments';
                    Tooltip = 'Co&mments';
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        ShowComment();
                    end;
                }
                action("Where-Used")
                {
                    ApplicationArea = All;
                    Caption = 'Where-Used';
                    Tooltip = 'Where-Used';
                    Image = ApplicationWorksheet;

                    trigger OnAction()
                    begin
                        ShowWhereUsed();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ControlsOnFormat();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Type := xRec.Type;
    end;

    var
        [InDataSet]
        Emphasize_G: Boolean;

    [Scope('OnPrem')]
    procedure ShowComment()
    var
        ProdOrderCompComment_LT: Record "Production BOM Comment Line";
    begin
        ProdOrderCompComment_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProdOrderCompComment_LT.SetRange("BOM Line No.", Rec."Line No.");
        ProdOrderCompComment_LT.SetRange("Version Code", Rec."Version Code");

        Page.Run(Page::"Prod. Order BOM Cmt. Sheet", ProdOrderCompComment_LT);
    end;

    [Scope('OnPrem')]
    procedure ShowWhereUsed()
    var
        Item_LT: Record Item;
        ProdBomHeader_LT: Record "Production BOM Header";
        ProdBOMWhereUsed_LP: Page "Prod. BOM Where-Used";
    begin
        if Rec.Type = Rec.Type::" " then
            exit;

        case Rec.Type of
            Rec.Type::Item:
                begin
                    Item_LT.Get(Rec."No.");
                    ProdBOMWhereUsed_LP.SetItem(Item_LT, WorkDate());
                end;
            Rec.Type::"Production BOM":
                begin
                    ProdBomHeader_LT.Get(Rec."No.");
                    ProdBOMWhereUsed_LP.SetProdBOM(ProdBomHeader_LT, WorkDate());
                end;
        end;
        ProdBOMWhereUsed_LP.RunModal();
        Clear(ProdBOMWhereUsed_LP);
    end;

    [Scope('OnPrem')]
    procedure WithOutBasePositions(WithOut_P: Boolean)
    begin
        if WithOut_P then
            Rec.SetRange("BET FN Base BOM", false)
        else
            Rec.SetRange("BET FN Base BOM");
    end;

    [Scope('OnPrem')]
    procedure UpdateSubPage()
    begin
        CurrPage.Update(false);
    end;

    local procedure ControlsOnFormat()
    begin
        Emphasize_G := Rec."BET FN Base BOM";
    end;
}

