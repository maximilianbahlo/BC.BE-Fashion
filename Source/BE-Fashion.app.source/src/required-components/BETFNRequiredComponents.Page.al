/// <summary>
/// 
/// 
/// Modules: [required-components]
/// </summary>
page 5079485 "BET FN Required Components"
{
    // beterna CLI 09.12.2018 Feld "ProduktgruppenFilter" im zuge Upgrade auf BC 130 CU1 gelöscht

    ApplicationArea = All;
    Caption = 'Required Components for Manufactoring';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Required Components";
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300247)
                {
                    ShowCaption = false;
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Editable = false;
                    }
                    field("Description 2"; Rec."Description 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description 2.';
                        Editable = false;
                    }
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor No.';
                        Editable = false;
                    }
                    field("Vendor Item No."; Rec."Vendor Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Item No.';
                        Editable = false;
                    }
                }
                group(Control1117300246)
                {
                    ShowCaption = false;
                    field("Unit Cost"; Rec."Unit Cost")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Unit Cost.';
                        Editable = false;
                    }
                    field("Unit Price"; Rec."Unit Price")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Unit Price.';
                        Editable = false;
                    }
                    field("Last Direct Cost"; Rec."Last Direct Cost")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Direct Cost.';
                        Editable = false;
                    }
                    field(KreditorFilter; VendorFilterTxt)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Filter.';
                        Caption = 'Vendor Filter';
                        TableRelation = Vendor;
                    }
                    field(ArtikelkategorieFilter; ItemCatFilterTxt)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Filter.';
                        Caption = 'Item Category Filter';
                        TableRelation = "Item Category";
                    }
                    field(NurArtikelAusFAAnzeigen; ShowOnlyItemsFromFA)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if only Items from Production Orders will be shown.';
                        Caption = 'Show only Items from Prod. Orders';
                    }
                }
            }
            repeater(Control1117300028)
            {
                Editable = false;
                ShowCaption = false;
                field("<Item No._2>"; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("<Description_2>"; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    DrillDown = false;
                    Lookup = false;
                }
                field("Negative Total"; Rec."Negative Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Negative Total.';
                }
                field("1"; Rec."1.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1.';
                    CaptionClass = Name[1];
                    Style = Attention;
                    StyleExpr = "1Attention";
                }
                field("2"; Rec."2.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2.';
                    CaptionClass = Name[2];
                    Style = Attention;
                    StyleExpr = "2Attention";
                }
                field("3"; Rec."3.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3.';
                    CaptionClass = Name[3];
                    Style = Attention;
                    StyleExpr = "3Attention";
                }
                field("4"; Rec."4.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4.';
                    CaptionClass = Name[4];
                    Style = Attention;
                    StyleExpr = "4Attention";
                }
                field("5"; Rec."5.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5.';
                    CaptionClass = Name[5];
                    Style = Attention;
                    StyleExpr = "5Attention";
                }
                field("6"; Rec."6.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 6.';
                    CaptionClass = Name[6];
                    Style = Attention;
                    StyleExpr = "6Attention";
                }
                field("7"; Rec."7.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 7.';
                    CaptionClass = Name[7];
                    Style = Attention;
                    StyleExpr = "7Attention";
                }
                field("8"; Rec."8.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 8.';
                    CaptionClass = Name[8];
                    Style = Attention;
                    StyleExpr = "8Attention";
                }
                field("9"; Rec."9.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 9.';
                    CaptionClass = Name[9];
                    Style = Attention;
                    StyleExpr = "9Attention";
                }
                field("10"; Rec."10.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 10.';
                    CaptionClass = Name[10];
                    Style = Attention;
                    StyleExpr = "10Attention";
                }
                field("11"; Rec."11.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 11.';
                    CaptionClass = Name[11];
                    Style = Attention;
                    StyleExpr = "11Attention";
                }
                field("12"; Rec."12.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 12.';
                    CaptionClass = Name[12];
                    Style = Attention;
                    StyleExpr = "12Attention";
                }
                field("13"; Rec."13.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 13.';
                    CaptionClass = Name[13];
                    Style = Attention;
                    StyleExpr = "13Attention";
                }
                field("14"; Rec."14.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 14.';
                    CaptionClass = Name[14];
                    Style = Attention;
                    StyleExpr = "14Attention";
                }
                field("15"; Rec."15.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 15.';
                    CaptionClass = Name[15];
                    Style = Attention;
                    StyleExpr = "15Attention";
                }
                field("16"; Rec."16.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 16.';
                    CaptionClass = Name[16];
                    Style = Attention;
                    StyleExpr = "16Attention";
                }
                field("17"; Rec."17.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 17.';
                    CaptionClass = Name[17];
                    Style = Attention;
                    StyleExpr = "17Attention";
                }
                field("18"; Rec."18.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 18.';
                    CaptionClass = Name[18];
                    Style = Attention;
                    StyleExpr = "18Attention";
                }
                field("19"; Rec."19.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 19.';
                    CaptionClass = Name[19];
                    Style = Attention;
                    StyleExpr = "19Attention";
                }
                field("20"; Rec."20.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 20.';
                    CaptionClass = Name[20];
                    Style = Attention;
                    StyleExpr = "20Attention";
                }
                field("21"; Rec."21.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 21.';
                    CaptionClass = Name[21];
                    Style = Attention;
                    StyleExpr = "21Attention";
                }
                field("22"; Rec."22.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 22.';
                    CaptionClass = Name[22];
                    Style = Attention;
                    StyleExpr = "22Attention";
                }
                field("23"; Rec."23.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 23.';
                    CaptionClass = Name[23];
                    Style = Attention;
                    StyleExpr = "23Attention";
                }
                field("24"; Rec."24.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 24.';
                    CaptionClass = Name[24];
                    Style = Attention;
                    StyleExpr = "24Attention";
                }
                field("25"; Rec."25.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 25.';
                    CaptionClass = Name[25];
                    Style = Attention;
                    StyleExpr = "25Attention";
                }
                field("26"; Rec."26.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 26.';
                    CaptionClass = Name[26];
                    Style = Attention;
                    StyleExpr = "26Attention";
                }
                field("27"; Rec."27.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 27.';
                    CaptionClass = Name[27];
                    Style = Attention;
                    StyleExpr = "27Attention";
                }
                field("28"; Rec."28.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 28.';
                    CaptionClass = Name[28];
                    Style = Attention;
                    StyleExpr = "28Attention";
                }
                field("29"; Rec."29.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 29.';
                    CaptionClass = Name[29];
                    Style = Attention;
                    StyleExpr = "29Attention";
                }
                field("30"; Rec."30.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 30.';
                    CaptionClass = Name[30];
                    Style = Attention;
                    StyleExpr = "30Attention";
                }
                field("31"; Rec."31.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 31.';
                    CaptionClass = Name[31];
                    Style = Attention;
                    StyleExpr = "31Attention";
                }
                field("32"; Rec."32.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 32.';
                    CaptionClass = Name[32];
                    Style = Attention;
                    StyleExpr = "32Attention";
                }
                field("33"; Rec."33.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 33.';
                    CaptionClass = Name[33];
                    Style = Attention;
                    StyleExpr = "33Attention";
                }
                field("34"; Rec."34.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 34.';
                    CaptionClass = Name[34];
                    Style = Attention;
                    StyleExpr = "34Attention";
                }
                field("35"; Rec."35.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 35.';
                    CaptionClass = Name[35];
                    Style = Attention;
                    StyleExpr = "35Attention";
                }
                field("36"; Rec."36.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 36.';
                    CaptionClass = Name[36];
                    Style = Attention;
                    StyleExpr = "36Attention";
                }
                field("37"; Rec."37.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 37.';
                    CaptionClass = Name[37];
                    Style = Attention;
                    StyleExpr = "37Attention";
                }
                field("38"; Rec."38.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 38.';
                    CaptionClass = Name[38];
                    Style = Attention;
                    StyleExpr = "38Attention";
                }
                field("39"; Rec."39.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 39.';
                    CaptionClass = Name[39];
                    Style = Attention;
                    StyleExpr = "39Attention";
                }
                field("40"; Rec."40.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 40.';
                    CaptionClass = Name[40];
                    Style = Attention;
                    StyleExpr = "40Attention";
                }
                field("41"; Rec."41.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 41.';
                    CaptionClass = Name[41];
                    Style = Attention;
                    StyleExpr = "41Attention";
                }
                field("42"; Rec."42.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 42.';
                    CaptionClass = Name[42];
                    Style = Attention;
                    StyleExpr = "42Attention";
                }
                field("43"; Rec."43.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 43.';
                    CaptionClass = Name[43];
                    Style = Attention;
                    StyleExpr = "43Attention";
                }
                field("44"; Rec."44.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 44.';
                    CaptionClass = Name[44];
                    Style = Attention;
                    StyleExpr = "44Attention";
                }
                field("45"; Rec."45.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 45.';
                    CaptionClass = Name[45];
                    Style = Attention;
                    StyleExpr = "45Attention";
                }
                field("46"; Rec."46.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 46.';
                    CaptionClass = Name[46];
                    Style = Attention;
                    StyleExpr = "46Attention";
                }
                field("47"; Rec."47.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 47.';
                    CaptionClass = Name[47];
                    Style = Attention;
                    StyleExpr = "47Attention";
                }
                field("48"; Rec."48.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 48.';
                    CaptionClass = Name[48];
                    Style = Attention;
                    StyleExpr = "48Attention";
                }
                field("49"; Rec."49.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 49.';
                    CaptionClass = Name[49];
                    Style = Attention;
                    StyleExpr = "49Attention";
                }
                field("50"; Rec."50.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 50.';
                    CaptionClass = Name[50];
                    Style = Attention;
                    StyleExpr = "50Attention";
                }
                field("51."; Rec."51.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 51.';
                    CaptionClass = Name[51];
                }
                field("52."; Rec."52.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 52.';
                    CaptionClass = Name[52];
                }
                field("53."; Rec."53.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 53.';
                    CaptionClass = Name[53];
                }
                field("54."; Rec."54.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 54.';
                    CaptionClass = Name[54];
                }
                field("55."; Rec."55.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 55.';
                    CaptionClass = Name[55];
                }
                field("56."; Rec."56.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 56.';
                    CaptionClass = Name[56];
                }
                field("57."; Rec."57.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 57.';
                    CaptionClass = Name[57];
                }
                field("58."; Rec."58.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 58.';
                    CaptionClass = Name[58];
                }
                field("59."; Rec."59.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 59.';
                    CaptionClass = Name[59];
                }
                field("60."; Rec."60.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 60.';
                    CaptionClass = Name[60];
                }
                field("61."; Rec."61.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 61.';
                    CaptionClass = Name[61];
                }
                field("62."; Rec."62.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 62.';
                    CaptionClass = Name[62];
                }
                field("63."; Rec."63.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 63.';
                    CaptionClass = Name[63];
                }
                field("64."; Rec."64.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 64.';
                    CaptionClass = Name[64];
                }
                field("65."; Rec."65.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 65.';
                    CaptionClass = Name[65];
                }
                field("66."; Rec."66.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 66.';
                    CaptionClass = Name[66];
                }
                field("67."; Rec."67.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 67.';
                    CaptionClass = Name[67];
                }
                field("68."; Rec."68.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 68.';
                    CaptionClass = Name[68];
                }
                field("69."; Rec."69.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 69.';
                    CaptionClass = Name[69];
                }
                field("70."; Rec."70.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 70.';
                    CaptionClass = Name[70];
                }
                field("71."; Rec."71.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 71.';
                    CaptionClass = Name[71];
                }
                field("72."; Rec."72.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 72.';
                    CaptionClass = Name[72];
                }
                field("73."; Rec."73.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 73.';
                    CaptionClass = Name[73];
                }
                field("74."; Rec."74.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 74.';
                    CaptionClass = Name[74];
                }
                field("75."; Rec."75.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 75.';
                    CaptionClass = Name[75];
                }
                field("76."; Rec."76.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 76.';
                    CaptionClass = Name[76];
                }
                field("77."; Rec."77.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 77.';
                    CaptionClass = Name[77];
                }
                field("78."; Rec."78.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 78.';
                    CaptionClass = Name[78];
                }
                field("79."; Rec."79.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 79.';
                    CaptionClass = Name[79];
                }
                field("80."; Rec."80.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 80.';
                    CaptionClass = Name[80];
                }
                field("81."; Rec."81.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 81.';
                    CaptionClass = Name[81];
                }
                field("82."; Rec."82.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 82.';
                    CaptionClass = Name[82];
                }
                field("83."; Rec."83.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 83.';
                    CaptionClass = Name[83];
                }
                field("84."; Rec."84.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 84.';
                    CaptionClass = Name[84];
                }
                field("85."; Rec."85.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 85.';
                    CaptionClass = Name[85];
                }
                field("86."; Rec."86.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 86.';
                    CaptionClass = Name[86];
                }
                field("87."; Rec."87.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 87.';
                    CaptionClass = Name[87];
                }
                field("88."; Rec."88.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 88.';
                    CaptionClass = Name[88];
                }
                field("89."; Rec."89.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 89.';
                    CaptionClass = Name[89];
                }
                field("90."; Rec."90.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 90.';
                    CaptionClass = Name[90];
                }
                field("91."; Rec."91.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 91.';
                    CaptionClass = Name[91];
                }
                field("92."; Rec."92.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 92.';
                    CaptionClass = Name[92];
                }
                field("93."; Rec."93.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 93.';
                    CaptionClass = Name[93];
                }
                field("94."; Rec."94.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 94.';
                    CaptionClass = Name[94];
                }
                field("95."; Rec."95.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 95.';
                    CaptionClass = Name[95];
                }
                field("96."; Rec."96.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 96.';
                    CaptionClass = Name[96];
                }
                field("97."; Rec."97.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 97.';
                    CaptionClass = Name[97];
                }
                field("98."; Rec."98.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 98.';
                    CaptionClass = Name[98];
                }
                field("99."; Rec."99.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 99.';
                    CaptionClass = Name[99];
                }
                field("100."; Rec."100.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 100.';
                    CaptionClass = Name[100];
                }
                field("101."; Rec."101.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 101.';
                    CaptionClass = Name[101];
                }
                field("102."; Rec."102.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 102.';
                    CaptionClass = Name[102];
                }
                field("103."; Rec."103.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 103.';
                    CaptionClass = Name[103];
                }
                field("104."; Rec."104.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 104.';
                    CaptionClass = Name[104];
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action(Calculate)
                {
                    ApplicationArea = All;
                    Caption = 'Calculate';
                    Tooltip = 'Calculate';
                    Image = Refresh;
                    ShortCutKey = 'Shift+Ctrl+L';

                    trigger OnAction()
                    var
                        TempRequiredComponents: Record "BET FN Required Components" temporary;
                    begin
                        Clear(TempRequiredComponents);
                        Rec.WerteÜbergabe(VendorFilterTxt, ItemCatFilterTxt, ProductGroupFilterTxt, ShowOnlyItemsFromFA);
                        Rec.BestandsübersichtFüllen(TempRequiredComponents);

                        ÜbergebeKopf(TempRequiredComponents);
                        if TempRequiredComponents.Find('-') then
                            repeat
                                ÜbergebeZeile(TempRequiredComponents);
                            until TempRequiredComponents.Next() = 0;
                    end;
                }
                action("Create Purchase Order")
                {
                    ApplicationArea = All;
                    Caption = 'Create Purchase Order';
                    Tooltip = 'Create Purchase Order';
                    Image = NewDocument;

                    trigger OnAction()
                    var
                        PDMSetup_LT: Record "BET FN PDM Setup";
                        PurchaseHeader: Record "Purchase Header";
                        PurchaseLine: Record "Purchase Line";
                        TempRequiredComponents: Record "BET FN Required Components" temporary;
                        NextLineNo: Integer;
                        Window: Dialog;
                        Counter: Integer;
                        Counter2: Integer;
                    begin
                        Window.Open('Artikel #1######### @2@@@@@@@@@@@@@@@@@@@q');
                        Counter := 0;
                        TempRequiredComponents.SetRange(TempRequiredComponents."Negative Total", true);
                        Counter2 := TempRequiredComponents.Count();
                        if TempRequiredComponents.Find('-') then
                            repeat
                                if TempRequiredComponents."Vendor No." = '' then
                                    exit;

                                if TempRequiredComponents."Vendor No." <> TempRequiredComponents."Vendor No." then begin
                                    PDMSetup_LT.Get();
                                    PurchaseHeader.Reset();
                                    PurchaseHeader.Init();
                                    PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
                                    PurchaseHeader."No." := '';
                                    PurchaseHeader.Insert(true);
                                    PurchaseHeader.Validate("Buy-from Vendor No.", TempRequiredComponents."Vendor No.");
                                    PDMSetup_LT.TestField("Transfer Location Code");
                                    PurchaseHeader.Validate("Location Code", PDMSetup_LT."Transfer Location Code");
                                    PurchaseHeader.Validate(PurchaseHeader."Expected Receipt Date", WorkDate());
                                    PurchaseHeader.Modify();
                                    NextLineNo := 10000;
                                end;

                                Window.Update(1, TempRequiredComponents."Item No.");
                                Counter += 1;
                                Window.Update(2, Round(Counter * 9999 / Counter2, 1));

                                PurchaseLine.Reset();
                                PurchaseLine.Init();
                                PurchaseLine.Validate("Document Type", PurchaseHeader."Document Type");
                                PurchaseLine.Validate("Document No.", PurchaseHeader."No.");
                                PurchaseLine."Line No." := NextLineNo;
                                NextLineNo += 10000;
                                PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
                                PurchaseLine.Validate("No.", TempRequiredComponents."Item No.");
                                PurchaseLine.Validate("Variant Code", TempRequiredComponents."Variant Code");
                                PurchaseLine.Insert();
                                TempRequiredComponents := TempRequiredComponents;
                            until TempRequiredComponents.Next() = 0;
                        Window.Close();

                        Page.Run(Page::"Purchase Order", PurchaseHeader);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate_Promoted; Calculate)
                {
                }
                actionref("Create Purchase Order_Promoted"; "Create Purchase Order")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // if IsServiceTier then
        SetForeColors()
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found: Boolean;
    begin
        TempRequiredComponents.Copy(Rec);
        Found := TempRequiredComponents.Find(Which);
        Rec := TempRequiredComponents;
        exit(Found);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps: Integer;
    begin
        TempRequiredComponents.Copy(Rec);
        ResultSteps := TempRequiredComponents.Next(Steps);
        Rec := TempRequiredComponents;
        exit(ResultSteps);
    end;

    trigger OnOpenPage()
    begin
        Name[1] := '11,HG,1,' + HeadLineLbl + Format(Date2DWY(CalcDate('<-1W>', Today()), 2)) + WarehouseLbl;
        Name[2] := '11,HG,1,' + HeadLineLbl + Format(Date2DWY(CalcDate('<-1W>', Today()), 2)) + OrderedLbl;
        Name[3] := '11,HG,1,' + HeadLineLbl + Format(Date2DWY(CalcDate('<-1W>', Today()), 2)) + ProdLbl;
        Name[4] := '11,HG,1,' + HeadLineLbl + Format(Date2DWY(CalcDate('<-1W>', Today()), 2)) + SumLbl;

        for i := 1 to 25 do begin
            a := i * 4;
            Name[a + 1] := '11,HG,1,' + Format(Date2DWY(CalcDate(StrSubstNo('<+%1W>', i - 1), Today()), 2)) + ' L';
            Name[a + 2] := '11,HG,1,' + Format(Date2DWY(CalcDate(StrSubstNo('<+%1W>', i - 1), Today()), 2)) + ' B';
            Name[a + 3] := '11,HG,1,' + Format(Date2DWY(CalcDate(StrSubstNo('<+%1W>', i - 1), Today()), 2)) + ' FA';
            Name[a + 4] := '11,HG,1,' + Format(Date2DWY(CalcDate(StrSubstNo('<+%1W>', i - 1), Today()), 2)) + ' S';
        end;

        ShowOnlyItemsFromFA := true;
    end;

    var
        TempRequiredComponents: Record "BET FN Required Components" temporary;
        Name: array[104] of Text[30];
        a: Integer;
        i: Integer;
        VendorFilterTxt: Text[30];
        ItemCatFilterTxt: Text[30];
        ProductGroupFilterTxt: Text[30];
        ShowOnlyItemsFromFA: Boolean;
        HeadLineLbl: Label 'W';
        WarehouseLbl: Label 'I';
        OrderedLbl: Label 'O';
        ProdLbl: Label 'PO';
        SumLbl: Label 'T';
        [InDataSet]
        "1Attention": Boolean;
        [InDataSet]
        "2Attention": Boolean;
        [InDataSet]
        "3Attention": Boolean;
        [InDataSet]
        "4Attention": Boolean;
        [InDataSet]
        "5Attention": Boolean;
        [InDataSet]
        "6Attention": Boolean;
        [InDataSet]
        "7Attention": Boolean;
        [InDataSet]
        "8Attention": Boolean;
        [InDataSet]
        "9Attention": Boolean;
        [InDataSet]
        "10Attention": Boolean;
        [InDataSet]
        "11Attention": Boolean;
        [InDataSet]
        "12Attention": Boolean;
        [InDataSet]
        "13Attention": Boolean;
        [InDataSet]
        "14Attention": Boolean;
        [InDataSet]
        "15Attention": Boolean;
        [InDataSet]
        "16Attention": Boolean;
        [InDataSet]
        "17Attention": Boolean;
        [InDataSet]
        "18Attention": Boolean;
        [InDataSet]
        "19Attention": Boolean;
        [InDataSet]
        "20Attention": Boolean;
        [InDataSet]
        "21Attention": Boolean;
        [InDataSet]
        "22Attention": Boolean;
        [InDataSet]
        "23Attention": Boolean;
        [InDataSet]
        "24Attention": Boolean;
        [InDataSet]
        "25Attention": Boolean;
        [InDataSet]
        "26Attention": Boolean;
        [InDataSet]
        "27Attention": Boolean;
        [InDataSet]
        "28Attention": Boolean;
        [InDataSet]
        "29Attention": Boolean;
        [InDataSet]
        "30Attention": Boolean;
        [InDataSet]
        "31Attention": Boolean;
        [InDataSet]
        "32Attention": Boolean;
        [InDataSet]
        "33Attention": Boolean;
        [InDataSet]
        "34Attention": Boolean;
        [InDataSet]
        "35Attention": Boolean;
        [InDataSet]
        "36Attention": Boolean;
        [InDataSet]
        "37Attention": Boolean;
        [InDataSet]
        "38Attention": Boolean;
        [InDataSet]
        "39Attention": Boolean;
        [InDataSet]
        "40Attention": Boolean;
        [InDataSet]
        "41Attention": Boolean;
        [InDataSet]
        "42Attention": Boolean;
        [InDataSet]
        "43Attention": Boolean;
        [InDataSet]
        "44Attention": Boolean;
        [InDataSet]
        "45Attention": Boolean;
        [InDataSet]
        "46Attention": Boolean;
        [InDataSet]
        "47Attention": Boolean;
        [InDataSet]
        "48Attention": Boolean;
        [InDataSet]
        "49Attention": Boolean;
        [InDataSet]
        "50Attention": Boolean;

    procedure UpdateForm()
    begin
    end;

    procedure "ÜbergebeKopf"("ÜbergabeKopf": Record "BET FN Required Components")
    begin
        TempRequiredComponents.Reset();
        TempRequiredComponents.DeleteAll();
        Clear(TempRequiredComponents);
    end;

    procedure "ÜbergebeZeile"("ÜbergabeOrderauskunftzeile": Record "BET FN Required Components")
    begin
        TempRequiredComponents.Init();
        TempRequiredComponents := ÜbergabeOrderauskunftzeile;
        TempRequiredComponents.Insert();
    end;

    procedure SetForeColor(L_FieldName: Text[80])
    var
        L_Wert: Integer;
    begin
        if Rec."Negative Total" then
            L_Wert := 255
        else
            L_Wert := 0;


        case L_FieldName of
            '1.':
                ;
            '2.':
                ;
            '3.':
                ;
            '4.':
                ;
            '5.':
                ;
            '6.':
                ;
            '7.':
                ;
            '8.':
                ;
            '9.':
                ;
            '10.':
                ;
            '11.':
                ;
            '12.':
                ;
            '13.':
                ;
            '14.':
                ;
            '15.':
                ;
            '16.':
                ;
            '17.':
                ;
            '18.':
                ;
            '19.':
                ;
            '20.':
                ;
            '21.':
                ;
            '22.':
                ;
            '23.':
                ;
            '24.':
                ;
            '25.':
                ;
            '26.':
                ;
            '27.':
                ;
            '28.':
                ;
            '29.':
                ;
            '30.':
                ;
            '31.':
                ;
            '32.':
                ;
            '33.':
                ;
            '34.':
                ;
            '35.':
                ;
            '36.':
                ;
            '37.':
                ;
            '38.':
                ;
            '39.':
                ;
            '40.':
                ;
            '41.':
                ;
            '42.':
                ;
            '43.':
                ;
            '44.':
                ;
            '45.':
                ;
            '46.':
                ;
            '47.':
                ;
            '48.':
                ;
            '49.':
                ;
            '50.':
                ;
        end;
    end;

    local procedure SetForeColors()
    begin
        // if not IsServiceTier then
        //     exit;

        if Rec."Negative Total" then begin
            "1Attention" := true;
            "2Attention" := true;
            "3Attention" := true;
            "4Attention" := true;
            "5Attention" := true;
            "6Attention" := true;
            "7Attention" := true;
            "8Attention" := true;
            "9Attention" := true;
            "10Attention" := true;
            "11Attention" := true;
            "12Attention" := true;
            "13Attention" := true;
            "14Attention" := true;
            "15Attention" := true;
            "16Attention" := true;
            "17Attention" := true;
            "18Attention" := true;
            "19Attention" := true;
            "20Attention" := true;
            "21Attention" := true;
            "22Attention" := true;
            "23Attention" := true;
            "24Attention" := true;
            "25Attention" := true;
            "26Attention" := true;
            "27Attention" := true;
            "28Attention" := true;
            "29Attention" := true;
            "30Attention" := true;
            "31Attention" := true;
            "32Attention" := true;
            "33Attention" := true;
            "34Attention" := true;
            "35Attention" := true;
            "36Attention" := true;
            "37Attention" := true;
            "38Attention" := true;
            "39Attention" := true;
            "40Attention" := true;
            "41Attention" := true;
            "42Attention" := true;
            "43Attention" := true;
            "44Attention" := true;
            "45Attention" := true;
            "46Attention" := true;
            "47Attention" := true;
            "48Attention" := true;
            "49Attention" := true;
            "50Attention" := true;
        end else begin
            "1Attention" := false;
            "2Attention" := false;
            "3Attention" := false;
            "4Attention" := false;
            "5Attention" := false;
            "6Attention" := false;
            "7Attention" := false;
            "8Attention" := false;
            "9Attention" := false;
            "10Attention" := false;
            "11Attention" := false;
            "12Attention" := false;
            "13Attention" := false;
            "14Attention" := false;
            "15Attention" := false;
            "16Attention" := false;
            "17Attention" := false;
            "18Attention" := false;
            "19Attention" := false;
            "20Attention" := false;
            "21Attention" := false;
            "22Attention" := false;
            "23Attention" := false;
            "24Attention" := false;
            "25Attention" := false;
            "26Attention" := false;
            "27Attention" := false;
            "28Attention" := false;
            "29Attention" := false;
            "30Attention" := false;
            "31Attention" := false;
            "32Attention" := false;
            "33Attention" := false;
            "34Attention" := false;
            "35Attention" := false;
            "36Attention" := false;
            "37Attention" := false;
            "38Attention" := false;
            "39Attention" := false;
            "40Attention" := false;
            "41Attention" := false;
            "42Attention" := false;
            "43Attention" := false;
            "44Attention" := false;
            "45Attention" := false;
            "46Attention" := false;
            "47Attention" := false;
            "48Attention" := false;
            "49Attention" := false;
            "50Attention" := false;
        end;
    end;
}

