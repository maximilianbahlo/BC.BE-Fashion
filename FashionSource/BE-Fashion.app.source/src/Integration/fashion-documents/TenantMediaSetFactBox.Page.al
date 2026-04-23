namespace BeTerna.Fashion.Integration.FashionDocuemnts;

/// <summary>
/// This page shows the default picture of a fashion document. Use "Picture"-field on item table or fashion documents.
/// The fashion document record needs to be temporary. Media Set needs to be in the Database. 
/// Don't forget to clear Media Set, if not needed after working with this page (use Codeunit "BET FN Tenant Media Mgt").
/// Modules: [fashion-documents]
/// </summary>
page 5594129 "Tenant Media Set FactBox"
{
    Caption = 'External Document';
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "BET FN Fashion Document";
    SourceTableTemporary = true;
    Extensible = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            field(Media; Rec.Media)
            {
                ShowCaption = false;
            }
        }
    }

    procedure SetRecord(var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        Rec.Copy(BETFNFashionDocument, BETFNFashionDocument.IsTemporary());
    end;
}