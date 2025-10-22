page 50260 "Eco Organizations List"
{
    PageType = List;
    SourceTable = "Eco Organizations";
    Caption = 'Eco-Organizations', comment = 'FRA="Liste des éco-organisations"';
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(New)
            {
                Caption = 'New';
                ApplicationArea = All;
                RunObject = page "Eco Organizations Card";
            }
        }
    }
}
