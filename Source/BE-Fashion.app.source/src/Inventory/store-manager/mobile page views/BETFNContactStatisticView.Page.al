/// <summary>
/// [store-manager]
/// </summary>
page 5407567 "BET FN Contact Statistic View"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Contact Statistic View";
    SourceTableTemporary = true;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(SourceNo; Rec."Source No.")
                {
                    CaptionClass = SourceCaption;
                    Visible = ShowSource;
                }
                field(SourceNo2; Rec."Source No. 2")
                {
                    CaptionClass = Source2Caption;
                    Visible = ShowSource2;
                }
                field(Description; Rec.Description)
                {
                    Visible = ShowDescription;
                }
                field(ItemNo; Rec."Item No.")
                {
                    Visible = ShowItemInfo;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#28332 Pending removal - field will be removed in future.';
                    ObsoleteTag = '23.0';
                }
                field(ItemDescription2; Rec."Item Description 2")
                {
                    Visible = ShowItemInfo;
                }
                field(Colour; Rec.Colour)
                {
                    Visible = ShowItemInfo;
                }
                field(ColourText; Rec."Colour Text")
                {
                    Visible = ShowItemInfo;
                }
                field(SizeRun; Rec."Size Run")
                {
                    Visible = ShowItemInfo;
                }
                field(Size; Rec.Size)
                {
                    Visible = ShowItemInfo;
                }
                field(PostingDate; Rec."Posting Date")
                {
                    Visible = ShowPostingDate;
                }
                field(LocationCode; Rec."Location Code")
                {
                    Visible = ShowLocation;
                }
                field(LocationName; Rec."Location Name")
                {
                    Visible = ShowLocation;
                }
                field(Quantity; Rec.Quantity)
                {
                    Visible = ShowQuantity;
                }
                field(SalesAmount; Rec."Sales Amount")
                {
                    Visible = ShowAmount;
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
        PageCaptionG: Text;
        Source2Caption: Text;
        SourceCaption: Text;

    /// <summary>
    /// SetParam.
    /// </summary>
    /// <param name="BETFNContactStatisticView">Temporary VAR Record "BET FN Contact Statistic View".</param>
    /// <param name="SourceTable">Integer.</param>
    /// <param name="Contact">Code[20].</param>
    procedure SetParam(var BETFNContactStatisticView: Record "BET FN Contact Statistic View" temporary; SourceTable: Integer; Contact: Code[20])
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ContactTable: Record Contact;
        ItemCategory: Record "Item Category";
        Location: Record Location;
        Text001Lbl: Label 'Sizes';
        Text002Lbl: Label 'Item Categories';
        Text003Lbl: Label 'Sales Channels';
        Text005Lbl: Label 'Sales Details';
    begin
        Rec.Copy(BETFNContactStatisticView, true);
        Rec.Reset();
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
                    PageCaptionG := Text001Lbl;
                    SourceCaption := BETFNSizesAssigned.FieldCaption("Size Run");
                    Source2Caption := BETFNSizesAssigned.FieldCaption(Size);
                end;
            Database::"Item Category":
                begin
                    PageCaptionG := Text002Lbl;
                    SourceCaption := ItemCategory.TableCaption;
                end;
            Database::Location:
                begin
                    PageCaptionG := Text003Lbl;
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
                    PageCaptionG := Text005Lbl;
                end;
        end;

        ContactTable.Get(Contact);
        PageCaptionG := ContactTable.Name + ' - ' + PageCaptionG;
        CurrPage.Caption := PageCaptionG;
    end;
}

