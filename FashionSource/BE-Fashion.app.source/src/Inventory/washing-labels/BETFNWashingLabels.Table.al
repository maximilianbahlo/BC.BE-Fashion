/// <summary>
/// 
/// 
/// Modules: [washing-labels]
/// </summary>
table 5138713 "BET FN Washing Labels"
{

    Caption = 'Washing Labels';
    DrillDownPageId = "BET FN Washing Labels";
    LookupPageId = "BET FN Washing Labels";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'The code is used to identify the washing label. W stands for Washing, B for Bleaching, D for Drying, I for Ironing and P for Professionell Dry Cleaning.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Washing Type"; Enum "BET FN Washing Type")
        {
            Caption = 'Washing Type';
            ToolTip = 'Specifies the Washing Type.';
            trigger OnValidate()
            begin
                case "Washing Type" of
                    "Washing Type"::Washing:
                        Sequence := 1;
                    "Washing Type"::Bleaching:
                        Sequence := 2;
                    "Washing Type"::Drying:
                        Sequence := 3;
                    "Washing Type"::Ironing:
                        Sequence := 4;
                    "Washing Type"::"Dry Cleaning":
                        Sequence := 5;
                end;
            end;
        }
        field(4; "Long Text"; Text[250])
        {
            Caption = 'Long Text';
            ToolTip = 'Specifies the Long Text.';
        }
        field(10; Picture; Blob)
        {
            Caption = 'Washing Label Symbol';
            Subtype = Bitmap;
            ToolTip = 'This field shows a pictogram of the assigned washing symbol © by GINETEX';
        }
        field(11; "Picture Media"; Media)
        {
            Caption = 'Washing Label Symbol';
            ToolTip = 'Media field for the Washing Label Symbol.';
        }
        field(100; "Picture Text"; Text[30])
        {
            Caption = 'Picture Text';
            ToolTip = 'Specifies the Picture Text.';
        }
        field(101; Fontsize; Integer)
        {
            ObsoleteState = Removed;
            ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
            ObsoleteTag = '25.2';
            Caption = 'Fontsize';
            ToolTip = 'Specifies the Fontsize.';
        }
        field(102; Width; Integer)
        {
            ObsoleteState = Removed;
            ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
            ObsoleteTag = '25.2';
            Caption = 'Width';
            ToolTip = 'Specifies the Width.';
        }
        field(103; Height; Integer)
        {
            ObsoleteState = Removed;
            ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
            ObsoleteTag = '25.2';
            Caption = 'Height';
            ToolTip = 'Specifies the Height.';
        }
        field(104; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; Sequence)
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Picture, Description)
        {
        }
        fieldgroup(Brick; "Code", "Picture Media", "Long Text", "Washing Type")
        {
        }
    }
    internal procedure CreateNotificationIfWashingSymbolsNotLicensed()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Notification: Notification;
        WashingLabelsNotLicensedLbl: Label 'Attention: Please check whether you have the right to use the care symbols protected by GINETEX trademark law. Further information can be found at www.ginetex.de/mitgliedschaft/ All Washing Symbols © by GINETEX';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Washing Symbols licensed" then begin
            Notification.Message := WashingLabelsNotLicensedLbl;
            Notification.Send();
        end;
    end;
}

