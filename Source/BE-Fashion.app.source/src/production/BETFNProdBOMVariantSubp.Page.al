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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control5079231)
            {
                ShowCaption = false;
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the value of the Type field.';
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Model No."; Rec."BET FN Model No")
                {
                    ToolTip = 'Specifies the value of the Model No. field.';
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Model No. 2"; Rec."BET FN Model No 2")
                {
                    ToolTip = 'Specifies the value of the Model No. 2 field.';
                }
                field("Model Variant"; Rec."BET FN Model Variant")
                {
                    ToolTip = 'Specifies the value of the Model Variant field.';
                    Caption = 'Model Variant';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.';
                    Visible = false;
                }
                field("Prod. BOM Line No. Base"; Rec."BET FN Prod BOM Ln No Base")
                {
                    ToolTip = 'Specifies the value of the Prod. BOM Line No. Base field.';
                    Visible = false;
                }
                field("Model Size Run"; Rec."BET FN Model Size Run")
                {
                    ToolTip = 'Specifies the value of the Model Size Run field.';
                }
                field("Model Size"; Rec."BET FN Model Size")
                {
                    ToolTip = 'Specifies the value of the Model Size field.';
                }
                field("Model Colour"; Rec."BET FN Model Colour")
                {
                    ToolTip = 'Specifies the value of the Model Colour field.';
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    Lookup = true;
                    LookupPageId = "Item List";
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("No. 2"; Rec."BET FN No 2")
                {
                    ToolTip = 'Specifies the value of the No. 2 field.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    Caption = 'Component Variant Code';
                    Visible = false;
                }
                field("Ingredient Size Run"; Rec."BET FN Ingredient Size Run")
                {
                    ToolTip = 'Specifies the value of the Ingredient Size Run field.';
                }
                field("Ingredient Size"; Rec."BET FN Ingredient Size")
                {
                    ToolTip = 'Specifies the value of the Ingredient Size field.';
                }
                field("Ingredient Colour"; Rec."BET FN Ingredient Colour")
                {
                    ToolTip = 'Specifies the value of the Ingredient Colour field.';
                }
                field(Position; Rec.Position)
                {
                    ToolTip = 'Specifies the value of the Position field.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Will Be Provided"; Rec."BET FN Will Be Provided")
                {
                    ToolTip = 'Specifies the value of the Will Be Provided field.';
                }
                field("Ingredient Vendor No."; Rec."BET FN Ingredient Vendor No")
                {
                    ToolTip = 'Specifies the value of the Ingredient Vendor No. field.';
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Ingredient Vendor Item No."; Rec."BET FN Ingredient Vend Item No")
                {
                    ToolTip = 'Specifies the value of the Ingredient Vendor Item No. field.';
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Calculation Formula"; Rec."Calculation Formula")
                {
                    ToolTip = 'Specifies the value of the Calculation Formula field.';
                    Visible = false;
                }
                field(Length; Rec.Length)
                {
                    ToolTip = 'Specifies the value of the Length field.';
                    Visible = false;
                }
                field(Width; Rec.Width)
                {
                    ToolTip = 'Specifies the value of the Width field.';
                    Visible = false;
                }
                field(Depth; Rec.Depth)
                {
                    ToolTip = 'Specifies the value of the Depth field.';
                    Visible = false;
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the value of the Weight field.';
                    Visible = false;
                }
                field("Quantity per"; Rec."Quantity per")
                {
                    ToolTip = 'Specifies the value of the Quantity per field.';
                    Visible = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                }
                field("Scrap %"; Rec."Scrap %")
                {
                    ToolTip = 'Specifies the value of the Scrap % field.';
                    Visible = false;
                }
                field("Routing Link Code"; Rec."Routing Link Code")
                {
                    ToolTip = 'Specifies the value of the Routing Link Code field.';
                }
                field("Position 2"; Rec."Position 2")
                {
                    ToolTip = 'Specifies the value of the Position 2 field.';
                    Visible = false;
                }
                field("Position 3"; Rec."Position 3")
                {
                    ToolTip = 'Specifies the value of the Position 3 field.';
                    Visible = false;
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the value of the Starting Date field.';
                    Visible = false;
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the value of the Ending Date field.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("&Component")
            {
                Caption = 'Component';
                action("Co&mments")
                {
                    Caption = 'Comments';
                    ToolTip = 'Comments';
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        ShowComment();
                    end;
                }
                action("Where-Used")
                {
                    Caption = 'Where-Used';
                    ToolTip = 'Where-Used';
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
        Emphasize_G: Boolean;

    procedure ShowComment()
    var
        ProdOrderCompComment_LT: Record "Production BOM Comment Line";
    begin
        ProdOrderCompComment_LT.SetRange("Production BOM No.", Rec."Production BOM No.");
        ProdOrderCompComment_LT.SetRange("BOM Line No.", Rec."Line No.");
        ProdOrderCompComment_LT.SetRange("Version Code", Rec."Version Code");

        Page.Run(Page::"Prod. Order BOM Cmt. Sheet", ProdOrderCompComment_LT);
    end;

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

    procedure WithOutBasePositions(WithOut_P: Boolean)
    begin
        if WithOut_P then
            Rec.SetRange("BET FN Base BOM", false)
        else
            Rec.SetRange("BET FN Base BOM");
    end;

    procedure UpdateSubPage()
    begin
        CurrPage.Update(false);
    end;

    local procedure ControlsOnFormat()
    begin
        Emphasize_G := Rec."BET FN Base BOM";
    end;
}

