import Foundation

enum LSOnboardingMockData {

    static let primaryLearnLanguages: [LSLanguage] = [
        LSLanguage(id: "en", name: "英语", englishName: "English", flag: "🇬🇧"),
        LSLanguage(id: "ja", name: "日语", englishName: "Japanese", flag: "🇯🇵"),
        LSLanguage(id: "es", name: "西班牙语", englishName: "Spanish", flag: "🇪🇸"),
        LSLanguage(id: "fr", name: "法语", englishName: "French", flag: "🇫🇷"),
        LSLanguage(id: "ko", name: "韩语", englishName: "Korean", flag: "🇰🇷"),
        LSLanguage(id: "de", name: "德语", englishName: "German", flag: "🇩🇪")
    ]

    static let primaryNativeLanguages: [LSLanguage] = [
        LSLanguage(id: "zh", name: "中文", englishName: "Chinese", flag: "🇨🇳"),
        LSLanguage(id: "en", name: "英语", englishName: "English", flag: "🇬🇧"),
        LSLanguage(id: "ja", name: "日语", englishName: "Japanese", flag: "🇯🇵"),
        LSLanguage(id: "es", name: "西班牙语", englishName: "Spanish", flag: "🇪🇸")
    ]

    static let extraNativeLanguages: [LSLanguage] = [
        LSLanguage(id: "zh-mandarin", name: "中文（普通话）", englishName: "Mandarin Chinese", flag: "🇨🇳"),
        LSLanguage(id: "yue", name: "粤语", englishName: "Cantonese", flag: "🇭🇰"),
        LSLanguage(id: "ja", name: "日语", englishName: "Japanese", flag: "🇯🇵"),
        LSLanguage(id: "ko", name: "韩语", englishName: "Korean", flag: "🇰🇷"),
        LSLanguage(id: "vi", name: "越南语", englishName: "Vietnamese", flag: "🇻🇳"),
        LSLanguage(id: "th", name: "泰语", englishName: "Thai", flag: "🇹🇭"),
        LSLanguage(id: "id", name: "印尼语", englishName: "Indonesian", flag: "🇮🇩"),
        LSLanguage(id: "ms", name: "马来语", englishName: "Malay", flag: "🇲🇾"),
        LSLanguage(id: "fil", name: "菲律宾语", englishName: "Filipino", flag: "🇵🇭"),
        LSLanguage(id: "hi", name: "印地语", englishName: "Hindi", flag: "🇮🇳")
    ]

    static let learningGoals: [LSLearningGoal] = [
        LSLearningGoal(id: "travel", title: "旅行", iconName: "airplane"),
        LSLearningGoal(id: "study", title: "留学", iconName: "graduationcap"),
        LSLearningGoal(id: "growth", title: "自我提升", iconName: "chart.line.uptrend.xyaxis"),
        LSLearningGoal(id: "career", title: "职场", iconName: "briefcase"),
        LSLearningGoal(id: "social", title: "社交", iconName: "bubble.left"),
        LSLearningGoal(id: "culture", title: "文化", iconName: "book.closed")
    ]

    static let quizQuestions: [LSQuizQuestion] = [
        LSQuizQuestion(
            id: "q1",
            prompt: "第一题：选择正确的翻译",
            partOfSpeech: "动词 · VERB",
            word: "abandon",
            exampleSentence: "\"She decided to ____ her project.\"",
            direction: "EN → 中文",
            options: [
                LSQuizOption(id: "a", label: "A", text: "保护"),
                LSQuizOption(id: "b", label: "B", text: "放弃"),
                LSQuizOption(id: "c", label: "C", text: "开启"),
                LSQuizOption(id: "d", label: "D", text: "支持")
            ],
            correctOptionID: "b"
        ),
        LSQuizQuestion(
            id: "q2",
            prompt: "第二题：选择正确的翻译",
            partOfSpeech: "名词 · NOUN",
            word: "obstacle",
            exampleSentence: "\"They faced a major ____ on the way.\"",
            direction: "EN → 中文",
            options: [
                LSQuizOption(id: "a", label: "A", text: "机会"),
                LSQuizOption(id: "b", label: "B", text: "结果"),
                LSQuizOption(id: "c", label: "C", text: "障碍"),
                LSQuizOption(id: "d", label: "D", text: "信号")
            ],
            correctOptionID: "c"
        ),
        LSQuizQuestion(
            id: "q3",
            prompt: "第三题：选择正确的翻译",
            partOfSpeech: "形容词 · ADJ",
            word: "fragile",
            exampleSentence: "\"This box contains ____ items.\"",
            direction: "EN → 中文",
            options: [
                LSQuizOption(id: "a", label: "A", text: "脆弱的"),
                LSQuizOption(id: "b", label: "B", text: "巨大的"),
                LSQuizOption(id: "c", label: "C", text: "便宜的"),
                LSQuizOption(id: "d", label: "D", text: "崭新的")
            ],
            correctOptionID: "a"
        ),
        LSQuizQuestion(
            id: "q4",
            prompt: "第四题：选择正确的翻译",
            partOfSpeech: "动词 · VERB",
            word: "negotiate",
            exampleSentence: "\"We need to ____ the contract.\"",
            direction: "EN → 中文",
            options: [
                LSQuizOption(id: "a", label: "A", text: "撕毁"),
                LSQuizOption(id: "b", label: "B", text: "复印"),
                LSQuizOption(id: "c", label: "C", text: "归档"),
                LSQuizOption(id: "d", label: "D", text: "协商")
            ],
            correctOptionID: "d"
        ),
        LSQuizQuestion(
            id: "q5",
            prompt: "第五题：选择正确的翻译",
            partOfSpeech: "名词 · NOUN",
            word: "deadline",
            exampleSentence: "\"The ____ is next Friday.\"",
            direction: "EN → 中文",
            options: [
                LSQuizOption(id: "a", label: "A", text: "假期"),
                LSQuizOption(id: "b", label: "B", text: "截止日期"),
                LSQuizOption(id: "c", label: "C", text: "开幕式"),
                LSQuizOption(id: "d", label: "D", text: "工资")
            ],
            correctOptionID: "b"
        )
    ]

    static let proficiencyLevels: [LSProficiencyLevel] = [
        LSProficiencyLevel(
            id: "a1",
            code: "A1",
            chineseName: "入门级",
            englishName: "Beginner",
            summary: "能理解并使用日常基础用语，完成最简单的信息交换，如自我介绍、询问他人基本情况。",
            skills: [
                LSSkillDescription(id: "listen", icon: "👂", title: "听力", detail: "能听懂缓慢清晰的日常问候和简单指令"),
                LSSkillDescription(id: "speak", icon: "💬", title: "口语", detail: "能用简单词汇进行自我介绍，回答基本问题"),
                LSSkillDescription(id: "read", icon: "📖", title: "阅读", detail: "能读懂简短的通知、海报和常见标识"),
                LSSkillDescription(id: "write", icon: "✍️", title: "写作", detail: "能填写个人信息的简单表格")
            ],
            barHeightRatio: 0.18
        ),
        LSProficiencyLevel(
            id: "a2",
            code: "A2",
            chineseName: "基础级",
            englishName: "Elementary",
            summary: "能理解与个人或家庭相关的常用语句，完成简单直接的日常交流任务。",
            skills: [
                LSSkillDescription(id: "listen", icon: "👂", title: "听力", detail: "能听懂关于熟悉话题的短对话和广播"),
                LSSkillDescription(id: "speak", icon: "💬", title: "口语", detail: "能用简单句子描述家人、工作和日常活动"),
                LSSkillDescription(id: "read", icon: "📖", title: "阅读", detail: "能读懂短文、菜单和简单的私人信件"),
                LSSkillDescription(id: "write", icon: "✍️", title: "写作", detail: "能写简短的便条和个人邮件")
            ],
            barHeightRatio: 0.32
        ),
        LSProficiencyLevel(
            id: "b1",
            code: "B1",
            chineseName: "进阶级",
            englishName: "Intermediate",
            summary: "能在熟悉环境中应对大多数情况，就熟悉话题进行连贯表达，描述经历与计划。",
            skills: [
                LSSkillDescription(id: "listen", icon: "👂", title: "听力", detail: "能听懂日常工作、学校和休闲场景的标准语速对话"),
                LSSkillDescription(id: "speak", icon: "💬", title: "口语", detail: "能就熟悉话题进行简单连贯的描述与表达观点"),
                LSSkillDescription(id: "read", icon: "📖", title: "阅读", detail: "能读懂日常事件相关的文章和私人信件"),
                LSSkillDescription(id: "write", icon: "✍️", title: "写作", detail: "能写关于熟悉话题的连贯短文")
            ],
            barHeightRatio: 0.50
        ),
        LSProficiencyLevel(
            id: "b2",
            code: "B2",
            chineseName: "高阶级",
            englishName: "Upper-Intermediate",
            summary: "能理解较复杂的具体或抽象话题，与母语者进行流畅自然的互动，几乎不费力。",
            skills: [
                LSSkillDescription(id: "listen", icon: "👂", title: "听力", detail: "能听懂较长报告、新闻广播及大部分影视作品"),
                LSSkillDescription(id: "speak", icon: "💬", title: "口语", detail: "能就广泛话题进行清晰详尽的表达，并阐明观点"),
                LSSkillDescription(id: "read", icon: "📖", title: "阅读", detail: "能读懂当代议题文章和文学作品节选"),
                LSSkillDescription(id: "write", icon: "✍️", title: "写作", detail: "能写关于多种话题的清晰详尽的文章和报告")
            ],
            barHeightRatio: 0.68
        ),
        LSProficiencyLevel(
            id: "c1",
            code: "C1",
            chineseName: "熟练级",
            englishName: "Advanced",
            summary: "能理解长篇且要求较高的文章并领会隐含意义，灵活有效地用于社交、学术和职业场合。",
            skills: [
                LSSkillDescription(id: "listen", icon: "👂", title: "听力", detail: "能听懂结构松散的长篇演讲，理解隐含意义"),
                LSSkillDescription(id: "speak", icon: "💬", title: "口语", detail: "能流利自如地表达，运用语言完成社交学术任务"),
                LSSkillDescription(id: "read", icon: "📖", title: "阅读", detail: "能理解长且复杂的事实性与文学性文本"),
                LSSkillDescription(id: "write", icon: "✍️", title: "写作", detail: "能写结构清晰且具说服力的复杂文章")
            ],
            barHeightRatio: 0.85
        ),
        LSProficiencyLevel(
            id: "c2",
            code: "C2",
            chineseName: "精通级",
            englishName: "Proficient",
            summary: "能轻松理解几乎所有听到或读到的内容，准确表达细微差别，达到接近母语者的水平。",
            skills: [
                LSSkillDescription(id: "listen", icon: "👂", title: "听力", detail: "能毫不费力地理解任何口头表达，无论速度如何"),
                LSSkillDescription(id: "speak", icon: "💬", title: "口语", detail: "能自发流利精准地表达，区分细微的语义差别"),
                LSSkillDescription(id: "read", icon: "📖", title: "阅读", detail: "能轻松读懂几乎所有书面形式的文本"),
                LSSkillDescription(id: "write", icon: "✍️", title: "写作", detail: "能写结构精巧的复杂文章，呈现清晰流畅的文风")
            ],
            barHeightRatio: 1.0
        )
    ]
}
