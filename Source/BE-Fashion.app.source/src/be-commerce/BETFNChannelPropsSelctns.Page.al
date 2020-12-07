/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407599 "BET FN Channel Props Selctns"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Properties Selections';

    layout
    {
        area(content)
        {
            field("Boolean_G[1]"; Boolean_G[1])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Language.';
                Caption = 'Language';
                Enabled = EnabledLanguage_G;
            }
            field("Boolean_G[2]"; Boolean_G[2])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Price Groups.';
                Caption = 'Customer Price Groups';
                Enabled = EnabledPriceGroup_G;
            }
            field("Boolean_G[3]"; Boolean_G[3])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Attachment Types.';
                Caption = 'Attachment Types';
                Enabled = EnabledAttachmentTypes_G;
            }
            field("Boolean_G[4]"; Boolean_G[4])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Country Posting Groups.';
                Caption = 'Country Posting Groups';
                Enabled = EnabledCountryPostGroup_G;
            }
            field("Boolean_G[5]"; Boolean_G[5])
            {
                ApplicationArea = All;
                Tooltip = 'Specifies General Business Posting Groups.';
                Caption = 'Gen. Bus. Posting Groups';
                Enabled = EnabledGenBusPostGroup_G;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        Clear(WebshopMgt_LC);
        WebshopMgt_LC.SetEnabledChannelProperties(SourceChannel_GT, Enabled_G);
        SetProberties();
    end;

    var
        SourceChannel_GT: Record "BET FN WS Channel";
        Boolean_G: array[15] of Boolean;
        Enabled_G: array[15] of Boolean;
        EnabledLanguage_G: Boolean;
        EnabledPriceGroup_G: Boolean;
        EnabledAttachmentTypes_G: Boolean;
        EnabledCountryPostGroup_G: Boolean;
        EnabledGenBusPostGroup_G: Boolean;

    [Scope('OnPrem')]
    procedure GetSelections(var Boolean_P: array[15] of Boolean)
    begin
        CopyArray(Boolean_P, Boolean_G, 1);
    end;

    [Scope('OnPrem')]
    procedure SetProberties()
    begin
        EnabledLanguage_G := Enabled_G[1];
        EnabledPriceGroup_G := Enabled_G[2];
        EnabledAttachmentTypes_G := Enabled_G[3];
        EnabledCountryPostGroup_G := Enabled_G[4];
        EnabledGenBusPostGroup_G := Enabled_G[5];
    end;

    [Scope('OnPrem')]
    procedure SetWebshopChannel(WebshopChannel_P: Code[20])
    begin
        SourceChannel_GT.Get(WebshopChannel_P);
    end;
}

