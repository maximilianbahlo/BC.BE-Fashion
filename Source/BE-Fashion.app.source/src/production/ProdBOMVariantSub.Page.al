page 5079429 "Prod. BOM Variant Sub."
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
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Model No."; "Model No.")
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Model No. 2"; "Model No. 2")
                {
                    ApplicationArea = All;
                }
                field("Model Variant"; "Model Variant")
                {
                    ApplicationArea = All;
                    Caption = 'Model Variant';
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Prod. BOM Line No. Base"; "Prod. BOM Line No. Base")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Model Size Run"; "Model Size Run")
                {
                    ApplicationArea = All;
                }
                field("Model Size"; "Model Size")
                {
                    ApplicationArea = All;
                }
                field("Model Colour"; "Model Colour")
                {
                    ApplicationArea = All;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Lookup = true;
                    LookupPageID = "Item List";
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("No. 2"; "No. 2")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Caption = 'Component Variant Code';
                    Visible = false;
                }
                field("Ingredient Size Run"; "Ingredient Size Run")
                {
                    ApplicationArea = All;
                }
                field("Ingredient Size"; "Ingredient Size")
                {
                    ApplicationArea = All;
                }
                field("Ingredient Colour"; "Ingredient Colour")
                {
                    ApplicationArea = All;
                }
                field(Position; Position)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Will Be Provided"; "Will Be Provided")
                {
                    ApplicationArea = All;
                }
                field("Ingredient Vendor No."; "Ingredient Vendor No.")
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Ingredient Vendor Item No."; "Ingredient Vendor Item No.")
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Calculation Formula"; "Calculation Formula")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Length; Length)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Width; Width)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Depth; Depth)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Weight; Weight)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Quantity per"; "Quantity per")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Scrap %"; "Scrap %")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Routing Link Code"; "Routing Link Code")
                {
                    ApplicationArea = All;
                }
                field("Position 2"; "Position 2")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Position 3"; "Position 3")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Starting Date"; "Starting Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Ending Date"; "Ending Date")
                {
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
        Type := xRec.Type;
    end;

    var
        [InDataSet]
        Emphasize_G: Boolean;

    [Scope('OnPrem')]
    procedure ShowComment()
    var
        ProdOrderCompComment_LT: Record "Production BOM Comment Line";
    begin
        ProdOrderCompComment_LT.SetRange("Production BOM No.", "Production BOM No.");
        ProdOrderCompComment_LT.SetRange("BOM Line No.", "Line No.");
        ProdOrderCompComment_LT.SetRange("Version Code", "Version Code");

        Page.Run(Page::"Prod. Order BOM Cmt. Sheet", ProdOrderCompComment_LT);
    end;

    [Scope('OnPrem')]
    procedure ShowWhereUsed()
    var
        Item_LT: Record Item;
        ProdBomHeader_LT: Record "Production BOM Header";
        ProdBOMWhereUsed_LP: Page "Prod. BOM Where-Used";
    begin
        if Type = Type::" " then
            exit;

        case Type of
            Type::Item:
                begin
                    Item_LT.Get("No.");
                    ProdBOMWhereUsed_LP.SetItem(Item_LT, WorkDate());
                end;
            Type::"Production BOM":
                begin
                    ProdBomHeader_LT.Get("No.");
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
            SetRange("Base BOM", false)
        else
            SetRange("Base BOM");
    end;

    [Scope('OnPrem')]
    procedure UpdateSubPage()
    begin
        CurrPage.Update(false);
    end;

    local procedure ControlsOnFormat()
    begin
        Emphasize_G := "Base BOM";
    end;
}

