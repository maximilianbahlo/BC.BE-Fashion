/// <summary>
/// Codeunit BET FN Fashion Checklist (ID 5079369).
/// </summary>
codeunit 5079369 "BET FN Fashion Checklist"
{
    Access = Public;
    Permissions = tabledata "All Profile" = r;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"System Initialization", OnAfterLogin, '', false, false)]
    local procedure SystemInitialization_OnAfterLogin()
    var
        Company: Record Company;
        Checklist: Codeunit Checklist;
    begin
        if not Checklist.ShouldInitializeChecklist(false) then
            exit;

        if not Company.Get(CompanyName()) then
            exit;

        if Company."Evaluation Company" then
            InitializeChecklistForEvaluationCompanies()
        else
            InitializeChecklistForNonEvaluationCompanies();

        Checklist.MarkChecklistSetupAsDone();
    end;

    local procedure InitializeChecklistForEvaluationCompanies()
    var
        TempAllProfiles: Record "All Profile" temporary;
        Checklist: Codeunit Checklist;
        GuidedExperience: Codeunit "Guided Experience";
        GuidedExperienceType: Enum "Guided Experience Type";
    begin
        // all roles
        GetAllRoles(TempAllProfiles);
        GuidedExperience.InsertLearnLink('Introduction', 'Introduction', 'Introduction to BE-terna Fashion.', 10, 'https://fashion.help.be-terna.com/');
        Checklist.Insert(GuidedExperienceType::Learn, 'https://fashion.help.be-terna.com/', 1000, TempAllProfiles, true);
        Checklist.Insert(GuidedExperienceType::"Assisted Setup", ObjectType::Page, Page::"BET FN Fashion Setup Wizard", 2000, TempAllProfiles, true);
        Checklist.Insert(GuidedExperienceType::"Manual Setup", ObjectType::Page, Page::"BET FN Fashion Setup", 3000, TempAllProfiles, true);
    end;

    local procedure InitializeChecklistForNonEvaluationCompanies()
    var
        TempAllProfiles: Record "All Profile" temporary;
        Checklist: Codeunit Checklist;
        GuidedExperience: Codeunit "Guided Experience";
        GuidedExperienceType: Enum "Guided Experience Type";
    begin
        // all roles
        GetAllRoles(TempAllProfiles);
        GuidedExperience.InsertLearnLink('Introduction', 'Introduction', 'Introduction to BE-terna Fashion.', 10, 'https://fashion.help.be-terna.com/');
        Checklist.Insert(GuidedExperienceType::Learn, 'https://fashion.help.be-terna.com/', 1000, TempAllProfiles, true);
        Checklist.Insert(GuidedExperienceType::"Assisted Setup", ObjectType::Page, Page::"BET FN Fashion Setup Wizard", 2000, TempAllProfiles, true);
        Checklist.Insert(GuidedExperienceType::"Manual Setup", ObjectType::Page, Page::"BET FN Fashion Setup", 3000, TempAllProfiles, true);
    end;

    local procedure GetAllRoles(var TempAllProfiles: Record "All Profile" temporary)
    begin
        AddRoleToList(TempAllProfiles, Page::"BET FN Accountant Role Ctr FN");
        AddRoleToList(TempAllProfiles, Page::"BET FN Bus Mgr Role Ctr FN");
        AddRoleToList(TempAllProfiles, Page::"BET FN Controlling Role Center");
        AddRoleToList(TempAllProfiles, Page::"BET FN EDI Role Center");
        AddRoleToList(TempAllProfiles, Page::"BET FN Fashion Role Center");
        AddRoleToList(TempAllProfiles, Page::"BET FN IT Role Center");
        AddRoleToList(TempAllProfiles, Page::"BET FN Logistician Role Center");
        AddRoleToList(TempAllProfiles, Page::"BET FN Mobile Storemanager RC");
        AddRoleToList(TempAllProfiles, Page::"BET FN PDM Role Center");
        AddRoleToList(TempAllProfiles, Page::"BET FN Purchaser Role Center");
        AddRoleToList(TempAllProfiles, Page::"BET FN Sales Agent Role Center");
        AddRoleToList(TempAllProfiles, Page::"BET FN Sales Area Mgt Role Ctr");
        AddRoleToList(TempAllProfiles, Page::"BET FN Store Manager Role Ctr");
    end;

    local procedure AddRoleToList(var TempAllProfile: Record "All Profile" temporary; RoleCenterID: Integer)
    var
        AllProfile: Record "All Profile";
    begin
        AllProfile.SetRange("Role Center ID", RoleCenterID);
        AddRoleToList(AllProfile, TempAllProfile);
    end;

    local procedure AddRoleToList(var AllProfile: Record "All Profile"; var TempAllProfile: Record "All Profile" temporary)
    begin
        if AllProfile.FindFirst() then begin
            TempAllProfile.TransferFields(AllProfile);
            TempAllProfile.Insert();
        end;
    end;
}