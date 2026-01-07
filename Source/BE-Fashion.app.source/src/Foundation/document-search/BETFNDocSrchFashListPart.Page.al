/// <summary>
/// ListPart for BET FN Customer Search
/// </summary>
page 5581096 "BET FN Doc.Srch Fash.ListPart"
{
    ApplicationArea = All;
    PageType = ListPart;
    SourceTable = "BET FN Document Search";
    SourceTableTemporary = true;
    Extensible = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    LinksAllowed = false;
    Permissions = tabledata "BET FN Document Search" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079210)
            {
                Editable = false;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Source No."; Rec."Source No.")
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Destination No."; Rec."Destination No.")
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Destination Name"; Rec."Destination Name")
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
            }

        }
    }

    trigger OnAfterGetRecord()
    begin
        Style_G := GetForeColor();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        exit(false);
    end;

    var
        Style_G: Text;

    local procedure GetForeColor(): Text
    begin
        case Rec."Source Type" of
            Database::"Sales Header",
            Database::"Purchase Header":
                case Rec."Source Subtype" of
                    1:
                        exit('Standard');        //schwarz Auftrag
                    2:
                        exit('Attention');      //rot     ungeb. Rechnung
                    3:
                        exit('Ambiguous');    //gelb    ungeb. Gutschrift
                end;
            Database::"Sales Header Archive",
          Database::"Purchase Header Archive":
                exit('Subordinate');  //grau
            Database::"Sales Invoice Header",
          Database::"Purch. Inv. Header":
                exit('AttentionAccent'); //violett
            Database::"Sales Cr.Memo Header",
          Database::"Purch. Cr. Memo Hdr.":
                exit('Ambiguous');    //orange
            Database::"Sales Shipment Header",
          Database::"Purch. Rcpt. Header":
                exit('Strong');    //dunkelgrün
            Database::"Warehouse Shipment Header",
          Database::"Warehouse Receipt Header":
                exit('Favorable');  //grün
            Database::"Posted Whse. Shipment Header",
          Database::"Posted Whse. Receipt Header":
                exit('Favorable');  //grün
            Database::"BET FN Advice Header":
                exit('StandardAccent'); //blau
            Database::"BET FN Posted Advice Header":
                exit('StrongAccent'); //blau-violett
        end;
    end;

    procedure DeleteTempTable()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CurrPage.Update(false);
    end;

    procedure SetTempSearchTable(var SearchTable_PT: Record "BET FN Document Search")
    begin
        DeleteTempTable();
        if SearchTable_PT.FindSet() then
            repeat
                Rec.Init();
                Rec := SearchTable_PT;
                Rec.Insert();
            until SearchTable_PT.Next() = 0;
        CurrPage.Update(false);
    end;

    procedure GetSelected(): Record "BET FN Document Search"
    begin
        exit(Rec);
    end;
}