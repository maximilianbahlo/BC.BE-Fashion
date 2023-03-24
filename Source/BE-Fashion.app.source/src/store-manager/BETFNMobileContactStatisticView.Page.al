page 5407567 "BET FN Contact Statistic View"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Contact Statistic View";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(SourceNo; Rec."Source No.")
                {
                    CaptionClass = SourceCaption;
                    Visible = ShowSource;
                    ToolTip = 'Specifies the value of the Herkunftsnr. field.';
                    ApplicationArea = All;
                }
                field(SourceNo2; Rec."Source No. 2")
                {
                    CaptionClass = Source2Caption;
                    Visible = ShowSource2;
                    ToolTip = 'Specifies the value of the Herkunftsnr. 2 field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    Visible = ShowDescription;
                    ToolTip = 'Specifies the value of the Beschreibung field.';
                    ApplicationArea = All;
                }
                field(ItemNo; Rec."Item No.")
                {
                    Visible = ShowItemInfo;
                    ToolTip = 'Specifies the value of the Artikelnr. field.';
                    ApplicationArea = All;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    Visible = ShowItemInfo;
                    ToolTip = 'Specifies the value of the Artikelbezeichnung field.';
                    ApplicationArea = All;
                }
                field(Colour; Rec.Colour)
                {
                    Visible = ShowItemInfo;
                    ToolTip = 'Specifies the value of the Colour field.';
                    ApplicationArea = All;
                }
                field(ColourText; Rec."Colour Text")
                {
                    Visible = ShowItemInfo;
                    ToolTip = 'Specifies the value of the Farbbeschreibung field.';
                    ApplicationArea = All;
                }
                field(SizeRun; Rec."Size Run")
                {
                    Visible = ShowItemInfo;
                    ToolTip = 'Specifies the value of the Size Run field.';
                    ApplicationArea = All;
                }
                field(Size; Rec.Size)
                {
                    Visible = ShowItemInfo;
                    ToolTip = 'Specifies the value of the Size field.';
                    ApplicationArea = All;
                }
                field(PostingDate; Rec."Posting Date")
                {
                    Visible = ShowPostingDate;
                    ToolTip = 'Specifies the value of the Buchungsdatum field.';
                    ApplicationArea = All;
                }
                field(LocationCode; Rec."Location Code")
                {
                    Visible = ShowLocation;
                    ToolTip = 'Specifies the value of the Lagerort field.';
                    ApplicationArea = All;
                }
                field(LocationName; Rec."Location Name")
                {
                    Visible = ShowLocation;
                    ToolTip = 'Specifies the value of the Lagerortname field.';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    Visible = ShowQuantity;
                    ToolTip = 'Specifies the value of the Menge field.';
                    ApplicationArea = All;
                }
                field(SalesAmount; Rec."Sales Amount")
                {
                    Visible = ShowAmount;
                    ToolTip = 'Specifies the value of the Verkaufsbetrag field.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    var
        ShowAmount: Boolean;
        ShowDescription: Boolean;
        ShowItemInfo: Boolean;
        ShowLocation: Boolean;
        ShowPostingDate: Boolean;
        ShowQuantity: Boolean;
        ShowSource: Boolean;
        ShowSource2: Boolean;
        PageCaption: Text;
        Source2Caption: Text;
        SourceCaption: Text;

    procedure SetParam(var BETFNContactStatisticView: Record "BET FN Contact Statistic View" temporary; SourceTable: Integer; Contact: Code[20])
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ContactTable: Record Contact;
        ItemCategory: Record "Item Category";
        Location: Record Location;
        Text001: Label 'Sizes';
        Text002: Label 'Item Categories';
        Text003: Label 'Sales Channels';
        Text004: Label 'Sales';
        Text005: Label 'Sales Details';
    begin
        Rec.Copy(BETFNContactStatisticView, true);
        Rec.Reset;
        Rec.FilterGroup(2);
        Rec.SetRange("Source Table", SourceTable);
        Rec.FilterGroup(0);

        //Default View
        ShowSource := true;
        ShowSource2 := false;
        ShowDescription := true;
        ShowItemInfo := false;
        ShowPostingDate := false;
        ShowLocation := false;
        ShowQuantity := true;
        ShowAmount := true;

        case SourceTable of
            Database::"BET FN Sizes Assigned":
                begin
                    ShowSource2 := true;
                    ShowDescription := false;
                    PageCaption := Text001;
                    SourceCaption := BETFNSizesAssigned.FieldCaption("Size Run");
                    Source2Caption := BETFNSizesAssigned.FieldCaption(Size);
                end;
            Database::"Item Category":
                begin
                    PageCaption := Text002;
                    SourceCaption := ItemCategory.TableCaption;
                end;
            Database::Location:
                begin
                    PageCaption := Text003;
                    SourceCaption := Location.TableCaption;
                end;
            // Database::"POS Receipt":
            //     begin
            //         ShowSource := false;
            //         ShowDescription := false;
            //         ShowLocation := true;
            //         ShowPostingDate := true;
            //         PageCaption := Text004;
            //     end;
            Database::"Item Ledger Entry":
                begin
                    ShowSource := false;
                    ShowItemInfo := true;
                    ShowLocation := true;
                    ShowPostingDate := true;
                    ShowDescription := false;
                    PageCaption := Text005;
                end;
        end;

        ContactTable.Get(Contact);
        PageCaption := ContactTable.Name + ' - ' + PageCaption;
        CurrPage.Caption := PageCaption;
    end;
}

