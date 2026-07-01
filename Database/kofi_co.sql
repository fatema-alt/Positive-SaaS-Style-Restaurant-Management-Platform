-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 01, 2026 at 10:58 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kofi_co`
--

-- --------------------------------------------------------

--
-- Table structure for table `ai_chat_logs`
--

CREATE TABLE `ai_chat_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `question` text NOT NULL,
  `answer` mediumtext NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ai_chat_logs`
--

INSERT INTO `ai_chat_logs` (`id`, `user_id`, `question`, `answer`, `created_at`) VALUES
(1, 11, 'Last 30 days sales analyze kore suggestion dao', 'আপনার গত ৩০ দিনের সেলস ডেটা বিশ্লেষণ করে নিচে বিস্তারিত রিপোর্ট এবং প্রয়োজনীয় পরামর্শ দেওয়া হলো:\n\n### ১. সরাসরি উত্তর (Direct Answer)\nগত ৩০ দিনে আপনার রেস্টুরেন্টে মোট **৮,৫৭৬.৪০ BDT** বিক্রি হয়েছে (মোট ২০টি অর্ডার থেকে)। আপনার খাবারের গ্রস প্রফিট মার্জিন বেশ ভালো (**৬৫.২৭%**), যার ফলে আনুমানিক নিট লাভ হয়েছে **৫,০৯৭.৪৬ BDT**। তবে, কফি শপ হিসেবে আপনার প্রধান কাঁচামাল (Coffee Beans ও Sugar) স্টক প্রায় শেষ পর্যায়ে রয়েছে, যা দ্রুত সমাধান করা প্রয়োজন।\n\n---\n\n### ২. মূল সংখ্যাসমূহ (Key Numbers)\n* **মোট বিক্রি (Total Sales):** ৮,৫৭৬.৪০ BDT (২০টি অর্ডার)\n* **গড় অর্ডার মূল্য (Average Order Value):** ৪২৮.৮২ BDT\n* **আনুমানিক নিট লাভ (Net Profit):** ৫,০৯৭.৪৬ BDT\n* **সেরা বিক্রিত ক্যাটাগরি:** Burgers (১,৭২০ BDT) এবং Desserts (১,৬৮০ BDT)\n* **সেরা বিক্রিত আইটেম:** Chocolate Cake (৬টি) এবং Lemonade (৫টি)\n* **অর্ডার সোর্স:** POS/Takeaway থেকে ১৬টি অর্ডার (৬,৭৫৭.৪০ BDT) এবং অনলাইন থেকে মাত্র ৪টি অর্ডার (১,৮১৯ BDT)\n* **জরুরি স্টক অ্যালার্ট:** Coffee Beans মাত্র ০.৭৮ কেজি এবং Sugar মাত্র ১.৪৩ কেজি অবশিষ্ট আছে।\n\n---\n\n### ৩. বিজনেস ইনসাইট (Business Insight)\n* **উচ্চ প্রফিট মার্জিন কিন্তু কম অর্ডার:** আপনার গ্রস মার্জিন ৬৫.২৭%, যা রেস্টুরেন্ট ব্যবসার জন্য চমৎকার। কিন্তু ৩০ দিনে মাত্র ২০টি অর্ডার এসেছে। অর্থাৎ, লাভ ভালো হলেও কাস্টমার বা অর্ডারের সংখ্যা অনেক কম।\n* **টেকঅ্যাওয়ে বনাম অনলাইন:** আপনার ৮০% অর্ডারই আসছে সরাসরি কাউন্টার (POS/Takeaway) থেকে। অনলাইন বা ডেলিভারি চ্যানেলটি এখনো অনেক দুর্বল (মাত্র ৪টি অর্ডার)।\n* **স্টক সংকট:** কফি শপ হওয়া সত্ত্বেও আপনার প্রধান উপাদান **Coffee Beans** এবং **Sugar** এর স্টক প্রায় শূন্যের কোঠায়। এটি দ্রুত রিস্টক না করলে বিক্রি বন্ধ হয়ে যেতে পারে।\n\n---\n\n### ৪. করণীয় পরামর্শ (Action Suggestions)\n1. **জরুরি ভিত্তিতে কাঁচামাল কিনুন:** অবিলম্বে Coffee Beans, Sugar এবং Heavy Cream অর্ডার করুন। কফি বিনের স্টক ৩ কেজির নিচে নামলেই অ্যালার্ট পাওয়ার কথা, যা এখন মাত্র ০.৭৮ কেজি।\n2. **কম্বো ডিল (Combo Offers) চালু করুন:** আপনার সবচেয়ে বেশি বিক্রি হওয়া আইটেম **Chocolate Cake**-এর সাথে **Americano** বা **Cold Coffee** মিলিয়ে একটি আকর্ষণীয় \"Dessert & Coffee Combo\" তৈরি করুন। এতে গড় অর্ডার মূল্য (AOV) আরও বাড়বে।\n3. **অনলাইন সেলস বৃদ্ধি:** অনলাইন অর্ডার বাড়াতে আপনার সোশ্যাল মিডিয়া পেজে (Facebook/Instagram) প্রচার চালান। প্রয়োজনে আপনার সচল কুপন কোড **KOFI10** বা **WELCOME** ব্যবহার করতে কাস্টমারদের উৎসাহিত করুন।\n4. **অফ-পিক আওয়ার প্রমোশন:** দুপুরের দিকে বা বিকেলে যখন বিক্রি কম থাকে, তখন \"Happy Hour\" ডিসকাউন্ট দিয়ে কাস্টমারদের আকৃষ্ট করতে পারেন।', '2026-06-28 00:29:12'),
(2, 11, 'Low stock item gula priority wise bolo', 'আপনার রেস্টুরেন্টের ইনভেন্টরি ডেটা অনুযায়ী ৩টি উপাদান বর্তমানে লো-স্টক (Low Stock) অবস্থায় আছে। নিচে এদের গুরুত্ব বা প্রায়োরিটি (Priority) অনুযায়ী তালিকা দেওয়া হলো:\n\n### ১. Direct Answer (গুরুত্বপূর্ণ তালিকা)\n*   **Priority 1: Coffee Beans (কফি বিন্স)** - সবচেয়ে জরুরি। স্টক প্রায় শেষ এবং আগের স্টকটির মেয়াদ শেষ হয়ে গেছে।\n*   **Priority 2: Sugar (চিনি)** - মাঝারি জরুরি। স্টক অ্যালার্ট লেভেলের নিচে এবং আগের স্টকের মেয়াদ শেষ।\n*   **Priority 3: Heavy Cream (হেভি ক্রিম)** - কম জরুরি (মেয়াদ আছে কিন্তু স্টক কম)।\n\n---\n\n### ২. Key Numbers (মূল সংখ্যাসমূহ)\n\n| উপাদান (Ingredient) | বর্তমান স্টক (Current Stock) | অ্যালার্ট লেভেল (Alert Level) | ইউনিট খরচ (Cost/Unit) | মেয়াদ উত্তীর্ণের তারিখ (Expiry) |\n| :--- | :--- | :--- | :--- | :--- |\n| **Coffee Beans** | **0.78 kg** | 3.00 kg | 899.99 BDT | 2026-06-01 (Expired) |\n| **Sugar (suger)** | **1.43 kg** | 3.00 kg | 50.00 BDT | 2026-06-05 (Expired) |\n| **Heavy Cream** | **1.85 L** | 3.00 L | 200.00 BDT | 2027-05-12 |\n\n---\n\n### ৩. Business Insight (ব্যবসায়িক বিশ্লেষণ)\n*   **কফি বিন্স ও চিনির সংকট:** আপনার গত ৩০ দিনের বিক্রির একটি বড় অংশ আসে **Coffee (1,310 BDT)** এবং **Desserts (1,680 BDT)** ক্যাটাগরি থেকে। কফি বিন্স এবং চিনি ছাড়া এই দুটি ক্যাটাগরির আইটেম তৈরি করা অসম্ভব। \n*   **মেয়াদ উত্তীর্ণের ঝুঁকি:** ডেটা অনুযায়ী Coffee Beans এবং Sugar-এর মেয়াদ জুন মাসের শুরুতেই শেষ হয়ে গেছে। কাস্টমারদের স্বাস্থ্যঝুঁকি এড়াতে এবং কফির স্বাদ ঠিক রাখতে দ্রুত নতুন স্টক আনা প্রয়োজন।\n\n---\n\n### ৪. Action Suggestions (করণীয় পদক্ষেপ)\n1.   **আজই কফি বিন্স অর্ডার করুন:** কফি বিন্সের স্টক ১ কেজিরও নিচে (০.৭৮ কেজি) নেমে গেছে। দ্রুত ভালো মানের কফি বিন্স সংগ্রহ করুন।\n2.   **চিনি ও ক্রিম রি-স্টক করুন:** চিনি এবং হেভি ক্রিম একসাথে অর্ডার করুন যাতে ডেলিভারি খরচ বাঁচানো যায়।\n3.   **সিস্টেম আপডেট করুন:** যদি নতুন স্টক অলরেডি কিনে থাকেন কিন্তু সিস্টেমে এন্ট্রি না করা হয়ে থাকে, তবে দ্রুত POS সিস্টেমে স্টক আপডেট করুন।', '2026-06-28 00:33:14'),
(3, 11, 'hiiiiiiii', 'Hello! Welcome to your **Kofi Co Restaurant POS** Business Assistant. I am here to help you monitor your sales, profits, stock, and overall restaurant performance. \n\nHere is a quick overview of your business status based on the latest data:\n\n### 1. Key Numbers (Last 30 Days)\n*   **Today\'s Sales:** 0.00 BDT (0 orders)\n*   **Total Sales (Last 30 Days):** 8,576.40 BDT (20 orders)\n*   **Average Order Value (AOV):** 428.82 BDT\n*   **Estimated Net Profit:** 5,097.46 BDT (with a strong Gross Margin of **65.27%**)\n*   **Top Selling Item:** Chocolate Cake (6 units sold, totaling 1,200.00 BDT)\n\n### 2. Business Insight\n*   **Sales Channels:** Your business is heavily reliant on walk-in/takeaway customers via the POS system, which accounts for **78.7% of your revenue** (6,757.40 BDT). Online delivery is currently a small contributor (only 4 orders).\n*   **Critical Stock Alert:** You are running extremely low on core ingredients. **Coffee Beans** (0.78 kg left) and **Sugar** (1.43 kg left) are well below their safety limit of 3.00 kg. Furthermore, their recorded expiry dates in the system have already passed (June 1st and June 5th, 2026).\n*   **Menu Performance:** Burgers (1,720.00 BDT) and Desserts (1,680.00 BDT) are your highest-earning categories.\n\n### 3. Action Suggestions\n*   **Immediate Restock:** Replenish your **Coffee Beans, Sugar, and Heavy Cream** immediately to avoid disrupting your coffee and dessert sales (which make up a massive portion of your revenue). Update their expiry dates in the system upon restocking.\n*   **Create a Combo Deal:** Since *Chocolate Cake* and *Coffee* (Americano/Cold Coffee) are highly popular, introduce a **\"Coffee & Cake\" afternoon combo** to push your average order value above 500 BDT.\n*   **Promote Online Ordering:** Your online sales are low. Try promoting your active coupon code **\"WELCOME\"** (which gives 200 BDT off on orders above 500 BDT) on your social media pages to boost online delivery orders.', '2026-06-28 00:33:47'),
(4, 11, 'Average order value kemon? Eta improve korar jonno ki korte pari?', '**১. সরাসরি উত্তর:**\nKofi Co Restaurant POS-এর গত ৩০ দিনের ডাটা অনুযায়ী আপনার **Average Order Value (AOV) বা গড় অর্ডার মূল্য হলো ৪২৮.৮২ BDT**। একটি ক্যাফে/রেস্টুরেন্টের জন্য এই গড় অর্ডার ভ্যালু বেশ ভালো, তবে সঠিক কিছু স্ট্র্যাটেজি ব্যবহার করে এটিকে ৫০০ BDT বা তার উপরে নিয়ে যাওয়া সম্ভব।\n\n---\n\n**২. প্রয়োজনীয় সংখ্যাসমূহ (Key Numbers):**\n* **গড় অর্ডার মূল্য (AOV):** ৪২৮.৮২ BDT\n* **মোট অর্ডার (গত ৩০ দিন):** ২০টি\n* **মোট বিক্রি (গত ৩০ দিন):** ৮,৫৭৬.৪০ BDT\n* **জনপ্রিয় আইটেমসমূহ:** Chocolate Cake (২০০ BDT), Beef Burger (২২০ BDT), Lemonade (৯০ BDT), এবং French Fries (১০০ BDT)।\n\n---\n\n**৩. বিজনেস ইনসাইট (Business Insight):**\n* আপনার কাস্টমাররা Chocolate Cake এবং Beef Burger-এর মতো প্রিমিয়াম আইটেমগুলো পছন্দ করছেন। \n* পাশাপাশি Lemonade এবং French Fries-এর মতো কম দামের সাইড আইটেমগুলোরও ভালো চাহিদা রয়েছে।\n* কাস্টমাররা যখন একটি মেইন আইটেম (যেমন: Burger বা Sandwich) অর্ডার করেন, তখন তার সাথে একটি ড্রিংক বা ডেজার্ট যোগ করার দারুণ সুযোগ থাকে। কাস্টমারদের একটু উৎসাহিত করলেই প্রতিটি অর্ডারের সাইজ বাড়ানো সম্ভব।\n\n---\n\n**৪. AOV বাড়ানোর জন্য কার্যকরী পরামর্শ (Action Suggestions):**\n\n* **কম্বো অফার (Combo Meals) তৈরি করুন:** \n  আলাদা আলাদা বিক্রি না করে \"Beef Burger + French Fries + Lemonade\" বা \"Coffee + Chocolate Cake\" মিলিয়ে একটি আকর্ষণীয় কম্বো প্যাকেজ তৈরি করুন। কম্বোর দাম সিঙ্গেল আইটেমগুলোর যোগফলের চেয়ে সামান্য কম রাখুন। এতে কাস্টমাররা বেশি আইটেম একসাথে কিনতে উৎসাহিত হবেন।\n  \n* **ক্রস-সেলিং (Cross-selling) চালু করুন:** \n  আপনার বিলিং কাউন্টারে স্টাফদের ট্রেইন্ড করুন যাতে কেউ Americano বা Cold Coffee অর্ডার করলে তারা ভদ্রভাবে জিজ্ঞেস করেন, *\"স্যার, সাথে কি এক স্লাইস Chocolate Cake বা French Fries দেব?\"*। এতে সহজেই অর্ডারের পরিমাণ বেড়ে যাবে।\n\n* **কুপন ও ডিসকাউন্টের সঠিক ব্যবহার:** \n  আপনার সিস্টেমে **WELCOME** কুপনটি রয়েছে যা ৫০০ BDT-এর উপরে অর্ডার করলে ২০০ BDT ফ্ল্যাট ডিসকাউন্ট দেয়। কাস্টমারদের এই কুপনটি ব্যবহারে উৎসাহিত করুন। ৫০০ টাকার লিমিট পার করার জন্য কাস্টমাররা নিজে থেকেই বাড়তি আইটেম অর্ডার করবেন।\n\n* **অ্যাড-অন (Add-ons) অপশন রাখুন:** \n  কফির সাথে এক্সট্রা ক্যারামেল সিরাপ, এক্সট্রা কফি শট বা বার্গারের সাথে এক্সট্রা চিজ যোগ করার অপশন রাখুন (যেমন: ২০-৪০ BDT-এর মধ্যে)। এগুলো খুব সহজেই অর্ডারের টোটাল ভ্যালু বাড়িয়ে দেয়।', '2026-06-28 00:37:28'),
(5, 11, 'most selling item konta', '**১. সরাসরি উত্তর:**\nগত ৩০ দিনে আপনার রেস্টুরেন্টের সবচেয়ে বেশি বিক্রি হওয়া আইটেম হলো **Chocolate Cake**।\n\n---\n\n**২. মূল সংখ্যাসমূহ (Key Numbers):**\n* **আইটেমের নাম:** Chocolate Cake\n* **মোট বিক্রি:** ৬ টি (6 Qty)\n* **মোট বিক্রয় মূল্য:** ১,২০০.০০ BDT\n* **মেনু মূল্য (প্রতি পিস):** ২০০.০০ BDT\n\n---\n\n**৩. বিজনেস ইনসাইট (Business Insight):**\nআপনার কাস্টমারদের মধ্যে ডেজার্ট আইটেম, বিশেষ করে Chocolate Cake-এর চাহিদা সবচেয়ে বেশি। তবে লক্ষ্য করার বিষয় হলো, আপনার কফি ক্যাটাগরির সেলসও বেশ ভালো (যেমন: Americano এবং Cold Coffee ৩টি করে বিক্রি হয়েছে)। কফি এবং কেক সাধারণত একসাথে ভালো চলে, তাই এই দুটিকে মিলিয়ে সেলস আরও বাড়ানোর দারুণ সুযোগ রয়েছে।\n\n---\n\n**৪. করণীয় পরামর্শ (Action Suggestions):**\n* **কম্বো অফার (Combo Offer):** একটি \"Coffee & Cake Combo\" অফার চালু করতে পারেন। যেমন: Chocolate Cake + Americano একসাথে অর্ডার করলে আকর্ষণীয় কিছু ছাড় দিতে পারেন।\n* **স্টক চেক করুন (Stock Alert):** আপনার ইনভেন্টরি ডেটা অনুযায়ী **Heavy Cream** এবং **Sugar**-এর স্টক বেশ কম (Low Stock)। Chocolate Cake এবং অন্যান্য ডেজার্ট তৈরি সচল রাখতে এই উপাদানগুলো দ্রুত রি-স্টক করুন।\n* **প্রোমোশন (Promotion):** যেহেতু এটি আপনার বেস্ট-সেলার, তাই আপনার অনলাইন সোর্স বা সোশ্যাল মিডিয়া পেজে Chocolate Cake-এর সুন্দর ছবি পোস্ট করে কাস্টমারদের আকৃষ্ট করতে পারেন।', '2026-06-28 00:45:29'),
(6, 11, 'most selling item', 'Summary:\nChocolate Cake is your top-selling item by both quantity and revenue over the last 30 days, followed closely by Lemonade and Beef Burgers.\n\nKey Numbers:\n• Top Item: Chocolate Cake\n• Quantity Sold: 6 units\n• Total Sales Value: 1200.00 BDT\n• Menu Price: 200.00 BDT\n\nBusiness Insight:\n• Desserts and sweet items are driving high-value sales, with Chocolate Cake contributing the most to your individual item revenue.\n• While Burgers and Coffee are highly popular categories overall, Chocolate Cake remains the single most popular item.\n\nSuggestions:\n• Create a combo offer bundling Chocolate Cake with popular beverages like Americano or Cold Coffee to increase the average order value.\n• Restock low ingredients like sugar and heavy cream immediately to ensure you do not run out of your best-selling dessert.', '2026-06-28 00:48:31'),
(7, 11, 'Last 30 days sales analyze kore suggestion dao', 'Summary:\nগত ৩০ দিনে ২০টি অর্ডার থেকে মোট ৮,৫৭৬.৪০ BDT সেল হয়েছে। সব খরচ বাদ দিয়ে আনুমানিক নেট প্রফিট হয়েছে ৫,০৯৭.৪৬ BDT এবং প্রতিটি অর্ডারের গড় মূল্য ছিল ৪২৮.৮২ BDT।\n\nKey Numbers:\n• Total Sales: 8,576.40 BDT\n• Total Orders: 20\n• Average Order Value: 428.82 BDT\n• Estimated Net Profit: 5,097.46 BDT\n• Low Stock Ingredients: Coffee Beans (0.78 kg), Sugar (1.43 kg), Heavy Cream (1.85 L)\n\nBusiness Insight:\n• আপনার গ্রস প্রফিট মার্জিন বেশ ভালো (৬৫.২৭%), যা নির্দেশ করে খাবারের উৎপাদন খরচ নিয়ন্ত্রণে আছে।\n• বেশিরভাগ অর্ডার আসছে সরাসরি POS বা টেকঅ্যাওয়ে (১৬টি অর্ডার) থেকে, অনলাইন বা ডেলিভারি সেল (মাত্র ৪টি অর্ডার) বেশ কম।\n• চকলেট কেক, লেমনেড এবং বার্গার আপনার সবচেয়ে বেশি বিক্রি হওয়া আইটেম। তবে কফি ও মিষ্টি জাতীয় খাবার বেশি বিক্রি হলেও কফি বিন এবং চিনির স্টক প্রায় শেষ পর্যায়ে।\n\nSuggestions:\n• কফি বিন এবং চিনি দ্রুত রি-স্টক করুন, অন্যথায় আপনার কফি ও ডেজার্ট আইটেমগুলোর বিক্রি বন্ধ হয়ে যেতে পারে।\n• অনলাইন সেল বাড়ানোর জন্য আপনার সচল কুপন কোডগুলো (যেমন WELCOME বা FLAT50) সোশ্যাল মিডিয়ায় প্রচার করুন।\n• বেশি বিক্রি হওয়া চকলেট কেক বা বার্গারের সাথে লেমনেড বা কফি মিলিয়ে আকর্ষণীয় কম্বো অফার তৈরি করুন, এতে এভারেজ অর্ডার ভ্যালু আরও বাড়বে।', '2026-06-28 00:48:48'),
(8, 11, 'Which menu items should I promote?', 'Summary:\nYou should promote Chocolate Cake and Beef Burgers as they are your highest revenue-generating items. However, you must restock coffee beans and sugar before launching any major promotions for coffee or desserts.\n\nKey Numbers:\n• Chocolate Cake Sales: BDT 1200.00 (6 units sold)\n• Beef Burger Sales: BDT 880.00 (4 units sold)\n• Top Category: Burgers (BDT 1720.00 total sales)\n• Critical Stock: Coffee Beans (0.78 kg left) and Sugar (1.43 kg left)\n\nBusiness Insight:\n• Chocolate Cake is your star item, bringing in the most revenue, while Burgers represent your highest-earning category.\n• Drinks like Lemonade are cheap to make and sell well, making them great for high-margin promotions.\n• Coffee and Desserts are popular but face an immediate stockout risk due to low ingredient levels.\n\nSuggestions:\n• Create a Burger and Lemonade combo deal to increase the average order value from BDT 428.82.\n• Immediately restock Coffee Beans, Sugar, and Heavy Cream to support your best-selling coffee and dessert categories.\n• Promote Chocolate Cake as an add-on during checkout for online and takeaway orders.', '2026-06-28 00:49:07'),
(9, 11, 'notun coupon ki launch kora uchit?', 'Summary:\nএখনি নতুন কুপন লঞ্চ করার প্রয়োজন নেই। আপনার বর্তমান কুপনগুলোই খুব কম ব্যবহার হয়েছে, তাই নতুন কুপন না এনে বর্তমান কুপনগুলোর প্রচার বাড়ানো উচিত।\n\nKey Numbers:\n• Total Active Coupons: 3\n• Total Coupon Used: 2\n• Average Order Value: 428.82 BDT\n• Total Orders (Last 30 Days): 20\n\nBusiness Insight:\n• আপনার ৩টি সক্রিয় কুপনের মধ্যে মাত্র ২টি ব্যবহার হয়েছে এবং FLAT50 কুপনটি একবারও ব্যবহার হয়নি।\n• কাস্টমাররা কুপন সম্পর্কে হয়তো জানেন না অথবা অনলাইন অর্ডারের সংখ্যা মাত্র ৪টি হওয়ায় কুপন ব্যবহার হচ্ছে না।\n\nSuggestions:\n• নতুন কুপন না বানিয়ে বর্তমান WELCOME এবং FLAT50 কুপনগুলো সোশ্যাল মিডিয়ায় প্রচার করুন।\n• অনলাইন অর্ডার বাড়ানোর জন্য অনলাইন কাস্টমারদের টার্গেট করে কুপন ব্যবহারের নিয়ম সহজ করুন।\n• এভারেজ অর্ডার ভ্যালু বাড়ানোর জন্য ৫০০ BDT-এর বেশি অর্ডারে আকর্ষণীয় ডিসকাউন্ট অফার করুন।', '2026-06-28 00:49:53'),
(10, 11, 'cjnKJSdcJc', 'Summary:\nYour restaurant generated 8,576.40 BDT in sales over the last 30 days with a healthy gross margin of 65.27%. However, there are no sales recorded today, and critical ingredients like coffee beans and sugar are running extremely low and have expired.\n\nKey Numbers:\n• Total Sales (Last 30 Days): 8,576.40 BDT\n• Total Orders: 20\n• Average Order Value: 428.82 BDT\n• Estimated Net Profit: 5,097.46 BDT\n• Low Stock Items: 3 (Coffee Beans, Sugar, Heavy Cream)\n\nBusiness Insight:\n• Chocolate Cake and Burgers are your top-performing items, driving the majority of your revenue.\n• Most of your sales (over 78%) come directly from POS walk-ins, while online orders remain low.\n• Coffee Beans and Sugar stocks are not only low but their recorded expiry dates have already passed, which is a major quality risk.\n\nSuggestions:\n• Restock and verify the expiry dates of Coffee Beans and Sugar immediately to avoid stopping coffee sales.\n• Launch a promotion for online orders to increase digital sales and delivery revenue.\n• Create a combo offer featuring Chocolate Cake with Coffee to increase the average order value.', '2026-06-28 01:04:23'),
(11, 11, 'Last 30 days business analysis dao', 'Summary:\nগত ৩০ দিনে Kofi Co Restaurant-এ মোট ৮,৫৭৬.৪০ BDT বিক্রি হয়েছে এবং ২০টি অর্ডার সম্পন্ন হয়েছে। ব্যবসার গ্রস প্রফিট মার্জিন বেশ ভালো (প্রায় ৬৫.২৭%), তবে স্টক সংকটের কারণে সামনে বিক্রি ব্যাহত হতে পারে।\n\nKey Numbers:\n• Total Sales: 8,576.40 BDT\n• Total Orders: 20\n• Average Order Value: 428.82 BDT\n• Estimated Net Profit: 5,097.46 BDT\n• Total Expense: 500.00 BDT\n\nBusiness Insight:\n• লাভজনক মেনু: চকলেট কেক এবং বার্গার ক্যাটাগরি থেকে সবচেয়ে বেশি রেভিনিউ আসছে।\n• স্টক ঝুঁকি: কফি বিনস (০.৭৮ কেজি) এবং চিনি (১.৪৩ কেজি) এর স্টক অনেক নিচে নেমে গেছে, যা দ্রুত রিফিল করা প্রয়োজন।\n• অর্ডার সোর্স: বেশিরভাগ অর্ডার সরাসরি POS বা টেকঅ্যাওয়ে থেকে এসেছে, অনলাইন ডেলিভারি এখনও বেশ কম (মাত্র ৪টি)।\n\nSuggestions:\n• কফি বিনস এবং চিনি দ্রুত স্টক করুন যাতে কফি ও ডেজার্ট বিক্রি বন্ধ না হয়।\n• অনলাইন সেলস বাড়ানোর জন্য \'FLAT50\' বা অন্যান্য অ্যাক্টিভ কুপনগুলো সোশ্যাল মিডিয়ায় প্রমোট করুন।\n• সবচেয়ে বেশি বিক্রি হওয়া চকলেট কেক এবং লেমনেড আইটেম দুটি একসাথে কম্বো অফার হিসেবে বিক্রি করতে পারেন।', '2026-06-28 01:04:35'),
(12, 11, 'Top selling item gula bolo', 'Summary:\nGata 30 dine apnar restaurant-er sobcheye beshi bikri howa item holo Chocolate Cake ebong Lemonade. Burgers ebong Desserts category theke sobcheye beshi revenue ashche.\n\nKey Numbers:\n• Chocolate Cake: 6 units (BDT 1200.00)\n• Lemonade: 5 units (BDT 450.00)\n• Beef Burger: 4 units (BDT 880.00)\n• French Fries: 4 units (BDT 400.00)\n\nBusiness Insight:\n• Chocolate Cake ebong Desserts category khub bhalo cholche, ja apnar profit margin barhate sahajjo korche.\n• Coffee category-teo bhalo sale ache, kintu Coffee Beans er stock khub e kom (0.78 kg), ja ekta boro risk.\n\nSuggestions:\n• Coffee Beans ebong Sugar druto reorder korun karon egulo low stock-e ache.\n• Chocolate Cake ebong Lemonade niye ekta combo offer banate paren bikri aro barhanor jonno.\n• Online orders barhanor jonno special discount ba promotion chalu korte paren.', '2026-06-28 01:05:15');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `type` enum('percent','fixed') NOT NULL DEFAULT 'fixed',
  `value` decimal(10,2) NOT NULL DEFAULT 0.00,
  `min_order` decimal(10,2) NOT NULL DEFAULT 0.00,
  `max_discount` decimal(10,2) DEFAULT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) NOT NULL DEFAULT 0,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `description`, `type`, `value`, `min_order`, `max_discount`, `usage_limit`, `used_count`, `start_date`, `end_date`, `status`, `created_at`) VALUES
(1, 'KOFI10', '10% off orders over ৳200', 'percent', 10.00, 200.00, 150.00, NULL, 1, NULL, NULL, 'active', '2026-06-09 23:43:53'),
(2, 'FLAT50', '৳50 off orders over ৳300', 'fixed', 50.00, 300.00, NULL, NULL, 0, NULL, NULL, 'active', '2026-06-09 23:43:53'),
(3, 'WELCOME', '৳200 off your first order', 'fixed', 200.00, 500.00, NULL, NULL, 1, NULL, NULL, 'active', '2026-06-09 23:43:53');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `phone` varchar(30) NOT NULL,
  `password` varchar(255) NOT NULL,
  `api_token` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive','blocked') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `phone`, `password`, `api_token`, `status`, `created_at`, `updated_at`) VALUES
(5, 'Fatema ', NULL, '01941724660', '$2y$10$n5.vWOe.qjzEjuJUXBuhROvW5G8eqOSKzmUMz2hvFtGXElTmBbYPi', '39a0e93224a359d10bc511b42c316868903a678fdbcad1bcace5baa5ad3c615c', 'active', '2026-06-05 16:28:30', '2026-06-28 01:46:07'),
(8, 'saidur', 'saidur@gmail.com', '12345678790', '$2y$10$wm.MA3Jt5pUYpT1X0mwWVOMH3t78jfdfa7Vnq8NwUFyIlncgdL.ze', '560937ce1f5236583ad8779643c52768cbc3f0c8f47d302878d8a828f52a86e0', 'active', '2026-06-07 17:19:45', '2026-06-07 20:52:27'),
(11, 'momo', 'nilimamomo123@gmail.com', '1234567879', '$2y$10$dh36pGLmg8UiggpyIp/CxuTqRV2UDog7m8kcqL/zpYSECY784dbbS', '1e18347642165e788aa71876f74897450c056ddef5305214deef77dac707e7c6', 'active', '2026-06-14 16:39:34', NULL),
(12, 'anika', '', '12345678791', '$2y$10$Ab50Nlpylqp7TELlDkl50uMXD/PzjYPSOcARAga8NFMzmbMTY2pSW', '1b9e5643743efe4988a01df7f87ca33601538d1b666d6acc5a483e661b8bf971', 'active', '2026-06-14 17:35:25', NULL),
(14, 'sara', 'sara123@gmail.com', '12345678792', '$2y$10$aSOwYm3dQY/uh9fxPDjEueMAmkx4h/AHYgzYQRvFdahpoLCVXazCC', 'c9fec364a422980ead706a3d4953990d8672d34af7d77a6f8eb3d6d055827c70', 'active', '2026-06-14 17:38:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `customer_addresses`
--

CREATE TABLE `customer_addresses` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `label` varchar(50) DEFAULT 'Home',
  `address` text NOT NULL,
  `city` varchar(100) DEFAULT NULL,
  `area` varchar(100) DEFAULT NULL,
  `is_default` tinyint(4) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT 'general',
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT 'cash',
  `expense_date` date DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `title`, `category`, `amount`, `payment_method`, `expense_date`, `reason`, `created_by`, `created_at`) VALUES
(4, 'broken chair', 'Other', 500.00, 'Cash', '2026-06-24', 'the chair was broken...bought a new one\r\n', 11, '2026-06-24 06:25:45');

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `unit_id` int(11) NOT NULL,
  `current_stock` decimal(10,2) DEFAULT 0.00,
  `low_stock_alert` decimal(10,2) DEFAULT 0.00,
  `cost_per_unit` decimal(10,2) DEFAULT 0.00,
  `expiry_date` date DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`id`, `name`, `unit_id`, `current_stock`, `low_stock_alert`, `cost_per_unit`, `expiry_date`, `status`, `created_at`, `updated_at`) VALUES
(13, 'Chicken', 2, 32.55, 5.00, 320.00, '2026-10-05', 'active', '2026-04-27 19:30:01', '2026-06-18 06:43:45'),
(14, 'Potato', 2, 52.20, 10.00, 49.99, '2026-05-20', 'active', '2026-04-27 19:30:43', '2026-06-25 10:36:33'),
(15, 'Coffee Beans', 2, 0.74, 3.00, 899.99, '2026-06-01', 'active', '2026-04-27 19:31:12', '2026-06-28 01:47:19'),
(16, 'Milk', 4, 8.86, 5.00, 80.00, '2026-05-05', 'active', '2026-04-27 19:31:43', '2026-06-28 01:47:19'),
(17, 'Burger Bun', 1, 38.85, 15.00, 15.00, '2026-05-07', 'active', '2026-04-27 19:32:20', '2026-06-24 06:26:23'),
(18, ' Cheese Slice', 1, 23.00, 10.00, 20.00, '2026-05-15', 'active', '2026-04-27 19:33:01', '2026-06-24 06:26:23'),
(19, 'Cooking Oil', 4, 16.18, 3.00, 180.00, '2026-08-01', 'active', '2026-04-27 19:34:01', '2026-06-25 10:36:33'),
(20, 'Beef', 2, 18.02, 5.00, 600.00, '2026-08-01', 'active', '2026-04-28 04:30:26', '2026-06-24 06:26:23'),
(21, 'suger', 2, 1.43, 3.00, 50.00, '2026-06-05', 'active', '2026-04-28 04:41:07', '2026-06-25 10:36:33'),
(22, 'Lettuce', 2, 9.13, 2.00, 50.00, '2026-05-21', 'active', '2026-04-28 04:45:29', '2026-06-24 06:26:23'),
(23, 'Sauce', 2, 19.40, 5.00, 100.00, '2026-06-01', 'active', '2026-04-28 04:46:16', '2026-06-24 06:26:23'),
(24, 'Salt', 2, 7.28, 2.00, 40.00, '2026-08-01', 'active', '2026-04-28 04:46:51', '2026-06-25 10:36:33'),
(25, 'Lemon', 2, 9.45, 2.00, 80.00, '2026-05-15', 'active', '2026-04-28 04:48:23', '2026-06-25 10:36:33'),
(26, 'Flour', 2, 18.20, 5.00, 80.00, '2026-07-30', 'active', '2026-04-28 04:49:22', '2026-06-24 06:26:23'),
(27, 'Egg', 1, 74.00, 10.00, 15.00, '2026-08-30', 'active', '2026-04-28 04:50:07', '2026-06-24 06:26:23'),
(28, 'Cocoa Powder', 2, 11999.76, 3.00, 50.00, '2026-10-12', 'active', '2026-04-28 04:50:54', '2026-06-24 06:26:23'),
(29, 'Butter', 2, 14.17, 2.00, 500.00, '2026-12-01', 'active', '2026-04-28 04:51:35', '2026-06-24 06:26:23'),
(30, 'Cream', 4, 9.50, 2.00, 300.00, '2026-08-13', 'active', '2026-04-28 04:52:17', '2026-06-09 12:14:48'),
(31, 'Ice', 2, 9.05, 2.00, 20.00, '2026-06-02', 'active', '2026-04-28 04:57:23', '2026-06-25 10:36:33'),
(37, 'Tomato', 2, 4.94, 1.00, 30.00, '2026-11-08', 'active', '2026-06-10 13:33:54', '2026-06-18 06:43:34'),
(39, 'Chocolate syrup', 2, 50.00, 5.00, 300.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(40, 'Vanilla syrup', 2, 50.00, 5.00, 250.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(41, 'Strawberry puree', 2, 50.00, 5.00, 200.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(42, 'Ice cream', 4, 100.00, 10.00, 150.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(43, 'Beef patty', 2, 50.00, 5.00, 600.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(44, 'Fried chicken patty', 2, 50.00, 5.00, 320.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(45, 'Mayonnaise', 2, 49.97, 5.00, 100.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-18 06:43:34'),
(46, 'Ketchup', 2, 50.00, 5.00, 80.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(47, 'Special sauce', 2, 50.00, 5.00, 120.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(48, 'Chocolate glaze', 2, 50.00, 5.00, 150.00, '2026-12-31', 'active', '2026-06-10 13:49:02', '2026-06-10 13:49:02'),
(49, 'Spaghetti Noodles', 2, 4.88, 1.00, 300.00, '2026-05-12', 'active', '2026-06-10 15:18:50', '2026-06-17 16:55:57'),
(50, 'Black Pepper', 2, 2.99, 1.00, 50.00, '2026-05-02', 'active', '2026-06-10 15:19:22', '2026-06-17 16:55:57'),
(51, 'Heavy Cream', 4, 1.85, 3.00, 200.00, '2027-05-12', 'active', '2026-06-10 15:20:53', '2026-06-17 16:55:57'),
(52, 'Parmesan Cheese', 2, 4.97, 2.00, 500.00, '2027-02-10', 'active', '2026-06-10 15:21:34', '2026-06-17 16:55:57'),
(53, 'Garlic', 2, 4.95, 1.00, 20.00, '2026-12-10', 'active', '2026-06-10 15:22:19', '2026-06-17 16:55:57'),
(54, 'Parsley', 2, 3.98, 1.00, 30.00, '2026-12-10', 'active', '2026-06-10 15:23:01', '2026-06-17 16:55:57');

-- --------------------------------------------------------

--
-- Table structure for table `menu_categories`
--

CREATE TABLE `menu_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_categories`
--

INSERT INTO `menu_categories` (`id`, `name`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Burgers', 'Juicy, flavorful burgers made fresh to order.', '1777303421_12d833e60a8d75bc18c3.jpg', 1, '2026-04-27 20:26:50', '2026-04-27 15:23:41'),
(2, 'Drinks', 'Refreshing cold beverages for every mood.', '1777303401_6d5af5176263d10f9cbb.jpg', 1, '2026-04-27 20:26:50', '2026-04-27 15:23:21'),
(3, 'Snacks', 'Quick bites and light treats for any time of day.', '1777303310_3086a7814ff69da0882e.jpg', 1, '2026-04-27 20:26:50', '2026-04-27 15:21:50'),
(4, 'Desserts', 'Sweet indulgences to satisfy your cravings.', '1777302678_489fad1bf719575cd411.png', 1, '2026-04-27 20:26:50', '2026-04-27 15:11:18'),
(5, 'Coffee', 'Rich and aromatic coffee crafted to perfection.', '1777303489_63a892e7608eca926670.jpg', 1, '2026-04-27 15:24:49', '2026-04-29 05:43:06'),
(7, 'Main', '\"A selection of hearty and satisfying main course dishes. ', '1782895495_bddd542896e3fa86e0c5.jpg', 1, '2026-06-10 15:34:01', '2026-07-01 14:44:55');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` enum('available','unavailable') DEFAULT 'available',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `is_featured` tinyint(4) DEFAULT 0,
  `preparation_time` int(11) DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `name`, `category_id`, `price`, `image`, `description`, `status`, `created_at`, `updated_at`, `is_featured`, `preparation_time`, `tags`) VALUES
(4, 'Chicken Burger', 1, 180.00, '1777304823_9c3e2a603271c1dee20c.jpg', 'Grilled chicken patty with fresh lettuce, tomato, and creamy mayonnaise in a soft bun.', 'available', '2026-04-27 15:47:03', '2026-06-13 15:14:35', 0, NULL, NULL),
(5, ' Beef Burger', 1, 220.00, '1777304897_54cbab5760c98ba13125.jpg', 'Juicy beef patty with melted cheese, lettuce, tomato, and tangy sauce, served in a fresh bun.', 'available', '2026-04-27 15:48:17', '2026-06-10 15:06:53', 0, NULL, NULL),
(6, 'Cold Coffee', 2, 120.00, '1777304987_26b8d375c55521cc11ec.jpg', 'Chilled creamy coffee with ice cubes, lightly sweetened for a refreshing beverage.\r\n', 'available', '2026-04-27 15:49:47', '2026-06-10 15:07:10', 0, NULL, NULL),
(7, 'Lemonade', 2, 90.00, '1777305052_098074a02ddc16b2030d.jpg', 'Freshly squeezed lemon juice with mint leaves, served cold and lightly sweetened.', 'available', '2026-04-27 15:50:52', '2026-06-10 15:07:35', 0, NULL, NULL),
(8, 'French Fries', 3, 100.00, '1777305132_0d4452ff64c250b05202.jpg', 'Crispy golden potato fries, lightly salted.\r\n', 'available', '2026-04-27 15:52:12', '2026-06-13 15:14:04', 0, NULL, NULL),
(9, 'Chicken Nuggets', 3, 160.00, '1777305185_f9db740c54f10d5041a4.jpg', 'Fried chicken bites with golden crust, served with a savory dipping sauce.\r\n', 'available', '2026-04-27 15:53:05', '2026-06-10 15:08:37', 0, NULL, NULL),
(10, 'Chocolate Cake', 4, 200.00, '1777305286_4c311068fe92112fed86.jpg', 'Rich chocolate layered cake with creamy filling, soft and sweet.', 'available', '2026-04-27 15:53:56', '2026-06-10 15:09:24', 0, NULL, NULL),
(11, 'Ice Cream', 4, 80.00, '1777305346_6fffdbf47b7312d3f5ff.jpg', 'Vanilla ice cream scoop', 'available', '2026-04-27 15:55:46', '2026-04-27 15:55:46', 0, NULL, NULL),
(12, 'Espresso', 5, 90.00, '1777305466_eb105174bb42078732c3.jpg', 'Strong and rich black coffee shot, hot and invigorating.\r\n', 'available', '2026-04-27 15:57:12', '2026-06-10 15:09:47', 0, NULL, NULL),
(13, 'Cappuccino', 5, 150.00, '1777305518_35c8b23071d36f590efe.jpg', 'Hot espresso with steamed milk and frothy milk foam, lightly sweetened.', 'available', '2026-04-27 15:58:38', '2026-06-10 15:10:38', 0, NULL, NULL),
(14, 'Latte', 5, 160.00, '1777305577_ca9a6f79da26aba6605c.jpg', 'Smooth espresso blended with creamy steamed milk, served hot.', 'available', '2026-04-27 15:59:37', '2026-06-10 15:10:24', 0, NULL, NULL),
(15, 'Americano', 5, 120.00, '1777305666_9647efdd64f2a92c3586.jpg', 'Espresso diluted with hot water for a smooth and mild coffee experience.', 'available', '2026-04-27 16:01:06', '2026-06-10 15:10:54', 0, NULL, NULL),
(17, 'Chocolate Frappe', 2, 200.00, '1782895752_1f078b70dce036743cfc.jpg', 'Rich chocolate blended with ice, cold, creamy, and sweet.', 'available', '2026-06-10 13:16:18', '2026-07-01 14:49:12', 0, NULL, NULL),
(18, 'Iced Latte', 2, 180.00, '1782895734_71152ed1e2efd85428c1.jpg', 'Cold espresso with milk and ice, lightly sweetened for a refreshing drink.', 'available', '2026-06-10 13:18:17', '2026-07-01 14:48:54', 0, NULL, NULL),
(19, 'Vanilla Cold Brew', 2, 190.00, '1782895665_8b3ff9d629765a582bdf.jpg', 'Smooth cold brew coffee with vanilla syrup and ice cubes, served cold.', 'available', '2026-06-10 13:22:07', '2026-07-01 14:47:45', 0, NULL, NULL),
(20, 'Strawberry Milkshake', 2, 150.00, '1782895633_6392e741a8ebeea2fdd6.jpg', 'Cold and sweet strawberry milkshake with ice cream, creamy and fruity.', 'available', '2026-06-10 13:23:09', '2026-07-01 14:47:13', 0, NULL, NULL),
(21, 'Chocolate Donut', 4, 80.00, '1782895620_a80ea5f963fa250a4963.jpg', 'Sweet chocolate glazed donut with a soft and fluffy texture.', 'available', '2026-06-10 13:24:23', '2026-07-01 14:47:00', 0, NULL, NULL),
(22, 'Caramel Macchiato', 5, 160.00, '1782895586_ded3b23800241fc714b1.jpg', 'Hot espresso with steamed milk, topped with caramel drizzle, creamy and sweet.', 'available', '2026-06-10 13:25:29', '2026-07-01 14:46:26', 0, NULL, NULL),
(23, 'Grilled Chicken Sandwich', 7, 220.00, '1782895569_990deaaab1146481b8f9.jpg', 'Warm sandwich with grilled chicken, fresh lettuce, tomato, and melted cheese.', 'available', '2026-06-10 15:14:31', '2026-07-01 14:46:09', 0, NULL, NULL),
(24, 'Spaghetti Alfredo Pasta', 7, 300.00, '1782895536_81f0c46fef9dafbdc296.jpg', 'Creamy Alfredo sauce tossed with spaghetti noodles, garnished with parmesan and herbs.\r\n', 'available', '2026-06-10 15:15:33', '2026-07-01 14:45:36', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL DEFAULT 'new_order',
  `title` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `title`, `message`, `order_id`, `is_read`, `created_at`) VALUES
(1, 'new_order', 'New Online Order', 'Order ORD-1039 received from Fatema ', 84, 1, '2026-06-07 12:57:36'),
(2, 'new_order', 'New Online Order', 'Order ORD-1040 received from saidur rahman', 85, 1, '2026-06-07 17:20:32'),
(3, 'new_order', 'New Online Order', 'Order ORD-1041 received from saidur', 86, 1, '2026-06-07 19:53:14'),
(4, 'new_order', 'New Online Order', 'Order ORD-1042 received from saidur', 87, 1, '2026-06-07 19:53:35'),
(5, 'new_order', 'New Online Order', 'Order ORD-1043 received from saidur', 88, 1, '2026-06-07 19:54:08'),
(6, 'new_order', 'New Online Order', 'Order ORD-1044 received from saidur', 89, 1, '2026-06-07 19:59:14'),
(7, 'new_order', 'New Online Order', 'Order ORD-1045 received from saidur', 90, 1, '2026-06-07 20:04:28'),
(8, 'new_order', 'New Online Order', 'Order ORD-1046 received from saidur', 91, 1, '2026-06-07 20:08:26'),
(9, 'new_order', 'New Online Order', 'Order ORD-1047 received from saidur', 92, 1, '2026-06-07 20:11:49'),
(10, 'new_order', 'New Online Order', 'Order ORD-1048 received from Fatema ', 93, 1, '2026-06-07 20:24:37'),
(11, 'new_order', 'New Online Order', 'Order ORD-1049 received from Fatema ', 94, 1, '2026-06-07 20:49:41'),
(12, 'new_order', 'New Online Order', 'Order ORD-1050 received from saidur', 95, 1, '2026-06-08 07:31:14'),
(13, 'new_order', 'New Online Order', 'Order ORD-1051 received from saidur', 96, 1, '2026-06-08 13:43:51'),
(14, 'new_order', 'New Online Order', 'Order ORD-1053 received from Fatema ', 98, 1, '2026-06-09 12:19:17'),
(15, 'new_order', 'New Online Order', 'Order ORD-1054 received from Fatema ', 99, 1, '2026-06-09 12:20:32'),
(21, 'new_order', 'New Online Order', 'Order ORD-1055 received from Test User', 100, 1, '2026-06-10 00:29:56'),
(22, 'new_order', 'New Online Order', 'Order ORD-1056 received from Test User', 101, 1, '2026-06-10 00:30:06'),
(23, 'new_order', 'New Online Order', 'Order ORD-1057 received from Fatema ', 102, 1, '2026-06-10 00:30:55'),
(24, 'new_order', 'New Online Order', 'Order ORD-1058 received from Fatema ', 103, 1, '2026-06-10 01:16:46'),
(25, 'new_order', 'New Online Order', 'Order ORD-1059 received from Fatema ', 104, 1, '2026-06-10 17:19:01'),
(26, 'new_order', 'New Online Order', 'Order ORD-1060 received from momo', 105, 1, '2026-06-14 17:02:19'),
(27, 'new_order', 'New Online Order', 'Order ORD-1072 received from Fatema ', 117, 1, '2026-06-28 01:46:51');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `order_no` varchar(50) NOT NULL,
  `customer_name` varchar(100) DEFAULT 'Walk-in Customer',
  `phone` varchar(30) DEFAULT NULL,
  `order_type` enum('dine_in','takeaway','delivery') DEFAULT 'takeaway',
  `source` enum('pos','online') DEFAULT 'pos',
  `address` text DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT 0.00,
  `discount` decimal(10,2) DEFAULT 0.00,
  `coupon_code` varchar(50) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT 0.00,
  `service_charge` decimal(10,2) DEFAULT 0.00,
  `delivery_charge` decimal(10,2) DEFAULT 0.00,
  `grand_total` decimal(10,2) DEFAULT 0.00,
  `payment_method_name` varchar(50) DEFAULT NULL,
  `status` enum('pending','accepted','preparing','ready','completed','served','paid','cancelled') NOT NULL DEFAULT 'pending',
  `payment_status` enum('unpaid','paid','partial') DEFAULT 'unpaid',
  `note` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `order_no`, `customer_name`, `phone`, `order_type`, `source`, `address`, `subtotal`, `discount`, `coupon_code`, `tax`, `service_charge`, `delivery_charge`, `grand_total`, `payment_method_name`, `status`, `payment_status`, `note`, `created_by`, `created_at`, `updated_at`) VALUES
(43, NULL, 'ORD-APR-001', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 300.00, 0.00, NULL, 0.00, 0.00, 0.00, 300.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-01 11:20:00', NULL),
(44, NULL, 'ORD-APR-002', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 420.00, 0.00, NULL, 0.00, 0.00, 0.00, 420.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-03 14:10:00', NULL),
(45, NULL, 'ORD-APR-003', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 260.00, 0.00, NULL, 0.00, 0.00, 0.00, 260.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-06 17:30:00', NULL),
(46, NULL, 'ORD-APR-004', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 540.00, 0.00, NULL, 0.00, 0.00, 0.00, 540.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-10 13:45:00', NULL),
(47, NULL, 'ORD-APR-005', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 390.00, 0.00, NULL, 0.00, 0.00, 0.00, 390.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-14 18:20:00', NULL),
(48, NULL, 'ORD-APR-006', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 720.00, 0.00, NULL, 0.00, 0.00, 0.00, 720.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-18 19:15:00', NULL),
(49, NULL, 'ORD-APR-007', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 480.00, 0.00, NULL, 0.00, 0.00, 0.00, 480.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-22 12:40:00', NULL),
(50, NULL, 'ORD-APR-008', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 650.00, 0.00, NULL, 0.00, 0.00, 0.00, 650.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-25 16:50:00', NULL),
(51, NULL, 'ORD-APR-009', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 510.00, 0.00, NULL, 0.00, 0.00, 0.00, 510.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-27 20:05:00', NULL),
(52, NULL, 'ORD-APR-010', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 850.00, 0.00, NULL, 0.00, 0.00, 0.00, 850.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-28 15:25:00', NULL),
(53, NULL, 'ORD-20260428074757', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 740.00, 0.00, NULL, 0.00, 0.00, 0.00, 740.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-28 07:47:57', NULL),
(54, NULL, 'ORD-20260428083933', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 310.00, 0.00, NULL, 0.00, 0.00, 0.00, 310.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-28 08:39:33', NULL),
(55, NULL, 'ORD-20260428090758', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 480.00, 0.00, NULL, 0.00, 0.00, 0.00, 480.00, NULL, 'paid', 'paid', NULL, 7, '2026-04-28 09:07:58', NULL),
(56, NULL, 'ORD-20260428133710', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 240.00, 24.00, NULL, 7.20, 24.00, 0.00, 247.20, NULL, 'paid', 'paid', NULL, 9, '2026-04-28 13:37:10', NULL),
(57, NULL, 'ORD-20260428180307', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 3480.00, 1740.00, NULL, 104.40, 348.00, 0.00, 2192.40, NULL, 'paid', 'paid', NULL, 1, '2026-04-28 18:03:07', NULL),
(58, NULL, 'ORD-20260429050143', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 320.00, 16.00, NULL, 9.60, 32.00, 0.00, 345.60, NULL, 'paid', 'paid', NULL, 1, '2026-04-29 05:01:43', NULL),
(59, NULL, 'ORD-20260429054424', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 500.00, 10.00, NULL, 15.00, 50.00, 0.00, 555.00, NULL, 'paid', 'paid', NULL, 1, '2026-04-29 05:44:24', NULL),
(60, NULL, 'ORD-20260429081114', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 120.00, 18.00, NULL, 3.60, 12.00, 0.00, 117.60, NULL, 'paid', 'paid', NULL, 1, '2026-04-29 08:11:14', NULL),
(64, NULL, 'ORD-20260429195433', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 600.00, 300.00, NULL, 18.00, 60.00, 0.00, 378.00, NULL, 'paid', 'paid', NULL, 1, '2026-04-29 19:54:33', NULL),
(65, NULL, 'ORD-20260429201240', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 860.00, 430.00, NULL, 25.80, 86.00, 0.00, 541.80, NULL, 'paid', 'paid', NULL, 1, '2026-04-29 20:12:40', NULL),
(66, NULL, 'ORD-20260430092630', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 1240.00, 620.00, NULL, 37.20, 124.00, 0.00, 781.20, NULL, 'paid', 'paid', NULL, 1, '2026-04-30 09:26:30', NULL),
(67, NULL, 'ORD-20260430092859', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 550.00, 55.00, NULL, 16.50, 55.00, 0.00, 566.50, NULL, 'paid', 'paid', NULL, 10, '2026-04-30 09:28:59', NULL),
(68, NULL, 'ORD-20260504084830', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 430.00, 43.00, NULL, 12.90, 43.00, 0.00, 442.90, NULL, 'paid', 'paid', NULL, 1, '2026-05-04 08:48:30', NULL),
(69, NULL, 'ORD-20260504085624', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 710.00, 141.93, NULL, 21.30, 71.00, 0.00, 660.37, NULL, 'paid', 'paid', NULL, 1, '2026-05-04 08:56:24', NULL),
(70, NULL, 'ORD-20260504111359', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 320.00, 160.00, NULL, 9.60, 32.00, 0.00, 201.60, NULL, 'paid', 'paid', NULL, 1, '2026-05-04 11:13:59', NULL),
(71, NULL, 'ORD-20260505090422', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 320.00, 0.00, NULL, 9.60, 32.00, 0.00, 361.60, NULL, 'paid', 'paid', NULL, 1, '2026-05-05 09:04:22', NULL),
(72, NULL, 'ORD-20260518184717', 'Mark', '01700000000', 'delivery', 'online', 'Dhaka', 360.00, 0.00, NULL, 0.00, 0.00, 0.00, 360.00, NULL, 'cancelled', 'unpaid', 'less sugar', NULL, '2026-05-18 18:47:17', '2026-06-27 23:40:47'),
(73, NULL, 'ORD-20260518190307', 'Mark', '01700000000', 'delivery', 'online', 'Dhaka', 360.00, 0.00, NULL, 0.00, 0.00, 0.00, 360.00, NULL, 'cancelled', 'unpaid', NULL, NULL, '2026-05-18 19:03:07', '2026-06-27 23:40:50'),
(74, NULL, 'ORD-20260602092114', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 360.00, 0.00, NULL, 10.80, 36.00, 0.00, 406.80, NULL, 'paid', 'paid', NULL, 11, '2026-06-02 09:21:14', NULL),
(75, NULL, 'ORD-20260602092149', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 440.00, 0.00, NULL, 13.20, 44.00, 0.00, 497.20, NULL, 'paid', 'paid', NULL, 11, '2026-06-02 09:21:49', NULL),
(76, NULL, 'ORD-20260602092252', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 320.00, 0.00, NULL, 9.60, 32.00, 0.00, 361.60, NULL, 'paid', 'paid', NULL, 11, '2026-06-02 09:22:52', NULL),
(77, NULL, 'ORD-20260603090531', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 300.00, 0.00, NULL, 9.00, 30.00, 0.00, 339.00, NULL, 'paid', 'paid', NULL, 11, '2026-06-03 09:05:31', NULL),
(78, 5, 'ORD-20260607114430', 'Fatema yeasmin Momo', '01941724660', 'delivery', 'online', 'Opposite goli of ABC INTERNATIONAL SCHOOL, Narayanganj', 320.00, 0.00, NULL, 0.00, 0.00, 30.00, 350.00, NULL, 'pending', 'unpaid', NULL, NULL, '2026-06-07 11:44:30', NULL),
(79, 5, 'ORD-20260607114544', 'Fatema yeasmin Momo', '01941724660', 'delivery', 'online', '', 590.00, 0.00, NULL, 0.00, 0.00, 30.00, 620.00, NULL, 'accepted', 'unpaid', NULL, NULL, '2026-06-07 11:45:44', '2026-06-07 12:42:30'),
(80, NULL, 'ORD-20260607114857', 'nilima', '1234567890', 'delivery', 'online', 'chasara', 500.00, 0.00, NULL, 0.00, 0.00, 30.00, 530.00, NULL, 'completed', '', NULL, NULL, '2026-06-07 11:48:57', '2026-06-07 17:21:27'),
(81, NULL, 'ORD-20260607114910', 'nilima', '1234567890', 'delivery', 'online', '', 430.00, 0.00, NULL, 0.00, 0.00, 30.00, 460.00, NULL, 'completed', 'unpaid', NULL, NULL, '2026-06-07 11:49:10', '2026-06-07 12:42:16'),
(82, NULL, 'ORD-20260607114932', 'nilima', '1234567890', 'delivery', 'online', '', 430.00, 0.00, NULL, 0.00, 0.00, 30.00, 460.00, NULL, 'completed', '', NULL, NULL, '2026-06-07 11:49:32', '2026-06-07 12:42:23'),
(83, 5, 'ORD-20260607120719', 'Fatema yeasmin Momo', '01941724660', 'delivery', 'online', '', 270.00, 0.00, NULL, 0.00, 0.00, 30.00, 300.00, NULL, 'completed', '', NULL, NULL, '2026-06-07 12:07:19', '2026-06-07 12:42:05'),
(84, 5, 'ORD-1039', 'Fatema ', '01941724660', 'delivery', 'online', '', 340.00, 0.00, NULL, 0.00, 0.00, 30.00, 370.00, 'BKASH', 'accepted', '', NULL, NULL, '2026-06-07 12:57:36', '2026-06-07 17:21:09'),
(85, 8, 'ORD-1040', 'saidur rahman', '12345678790', 'delivery', 'online', 'Opposite goli of ABC INTERNATIONAL SCHOOL, Dhaka -Narayangonj link road,moddhe sastapur\nNarayangonj', 280.00, 0.00, NULL, 0.00, 0.00, 30.00, 310.00, 'CARD', 'completed', '', NULL, NULL, '2026-06-07 17:20:32', '2026-06-07 17:21:21'),
(86, 8, 'ORD-1041', 'saidur', '12345678790', 'delivery', 'online', '', 370.00, 0.00, NULL, 0.00, 0.00, 30.00, 400.00, 'SSLZ', 'pending', '', NULL, NULL, '2026-06-07 19:53:14', NULL),
(87, 8, 'ORD-1042', 'saidur', '12345678790', 'delivery', 'online', '', 370.00, 0.00, NULL, 0.00, 0.00, 30.00, 400.00, 'SSLZ', 'pending', '', NULL, NULL, '2026-06-07 19:53:35', NULL),
(88, 8, 'ORD-1043', 'saidur', '12345678790', 'delivery', 'online', '', 370.00, 0.00, NULL, 0.00, 0.00, 30.00, 400.00, 'CASH', 'pending', 'unpaid', NULL, NULL, '2026-06-07 19:54:08', NULL),
(89, 8, 'ORD-1044', 'saidur', '12345678790', 'delivery', 'online', '', 220.00, 0.00, NULL, 0.00, 0.00, 30.00, 250.00, 'SSLZ', 'pending', 'unpaid', NULL, NULL, '2026-06-07 19:59:14', NULL),
(90, 8, 'ORD-1045', 'saidur', '12345678790', 'delivery', 'online', 'chasara', 220.00, 0.00, NULL, 0.00, 0.00, 30.00, 250.00, 'SSLZ', 'pending', 'unpaid', NULL, NULL, '2026-06-07 20:04:28', NULL),
(91, 8, 'ORD-1046', 'saidur', '12345678790', 'delivery', 'online', 'Opposite goli of ABC INTERNATIONAL SCHOOL, Dhaka -Narayangonj link road,moddhe sastapur\nNarayangonj', 220.00, 0.00, NULL, 0.00, 0.00, 30.00, 250.00, 'SSLZ', 'pending', 'unpaid', NULL, NULL, '2026-06-07 20:08:26', NULL),
(92, 8, 'ORD-1047', 'saidur', '12345678790', 'delivery', 'online', 'Opposite goli of ABC INTERNATIONAL SCHOOL, Dhaka -Narayangonj link road,moddhe sastapur\nNarayangonj', 220.00, 0.00, NULL, 0.00, 0.00, 30.00, 250.00, 'SSLZ', 'pending', 'unpaid', NULL, NULL, '2026-06-07 20:11:49', NULL),
(93, 5, 'ORD-1048', 'Fatema ', '01941724660', 'delivery', 'online', '', 320.00, 0.00, NULL, 0.00, 0.00, 30.00, 350.00, 'CASH', 'accepted', 'unpaid', NULL, NULL, '2026-06-07 20:24:37', '2026-06-08 13:44:37'),
(94, 5, 'ORD-1049', 'Fatema ', '01941724660', 'delivery', 'online', 'chasara', 640.00, 0.00, NULL, 0.00, 0.00, 30.00, 670.00, 'SSLZ', 'accepted', 'paid', NULL, NULL, '2026-06-07 20:49:41', '2026-06-07 20:50:03'),
(95, 8, 'ORD-1050', 'saidur', '12345678790', 'delivery', 'online', 'jamtola\n', 320.00, 0.00, NULL, 0.00, 0.00, 30.00, 350.00, 'CASH', 'completed', 'unpaid', NULL, NULL, '2026-06-08 07:31:14', '2026-06-08 07:32:44'),
(96, 8, 'ORD-1051', 'saidur', '12345678790', 'delivery', 'online', 'jamtola', 380.00, 0.00, NULL, 0.00, 0.00, 30.00, 410.00, 'CASH', 'completed', 'paid', 'Delivery time: ASAP (20–30 min)\nDelivery note: make the burger extra juicy', NULL, '2026-06-08 13:43:51', '2026-06-08 13:44:55'),
(97, NULL, 'ORD-20260609121448', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 680.00, 0.00, NULL, 20.40, 68.00, 0.00, 768.40, NULL, 'paid', 'paid', NULL, 11, '2026-06-09 12:14:48', NULL),
(98, 5, 'ORD-1053', 'Fatema ', '01941724660', 'delivery', 'online', 'chasara', 800.00, 0.00, NULL, 0.00, 0.00, 30.00, 830.00, 'SSLZ', 'cancelled', 'unpaid', 'Delivery time: ASAP (20–30 min)\nDelivery note: make it more chocolatey', NULL, '2026-06-09 12:19:17', '2026-06-10 01:15:56'),
(99, 5, 'ORD-1054', 'Fatema ', '01941724660', 'delivery', 'online', 'chasara', 400.00, 0.00, NULL, 0.00, 0.00, 30.00, 430.00, 'SSLZ', 'accepted', 'paid', 'Delivery time: ASAP (20–30 min)', NULL, '2026-06-09 12:20:31', '2026-06-09 12:20:58'),
(100, 5, 'ORD-1055', 'Test User', '01700000000', 'delivery', 'online', 'Test Address', 220.00, 0.00, NULL, 0.00, 0.00, 30.00, 250.00, 'CASH', 'cancelled', 'unpaid', 'Delivery time: ASAP', NULL, '2026-06-10 00:29:56', '2026-06-10 00:35:54'),
(101, 5, 'ORD-1056', 'Test User', '01700000000', 'delivery', 'online', 'Test Address', 220.00, 0.00, NULL, 0.00, 0.00, 30.00, 250.00, 'CASH', 'cancelled', 'unpaid', 'Delivery time: ASAP', NULL, '2026-06-10 00:30:06', '2026-06-10 00:34:48'),
(102, 5, 'ORD-1057', 'Fatema ', '01941724660', 'delivery', 'online', 'Chasara\n', 310.00, 31.00, 'KOFI10', 0.00, 0.00, 30.00, 309.00, 'CASH', 'completed', 'paid', 'Delivery time: ASAP (20–30 min)', NULL, '2026-06-10 00:30:55', '2026-06-10 00:31:22'),
(103, 5, 'ORD-1058', 'Fatema ', '01941724660', 'delivery', 'online', 'shibumarket', 360.00, 0.00, NULL, 0.00, 0.00, 30.00, 390.00, 'CASH', 'cancelled', 'unpaid', 'Delivery time: ASAP (20–30 min)\nDelivery note: less suger', NULL, '2026-06-10 01:16:46', '2026-06-10 01:17:10'),
(104, 5, 'ORD-1059', 'Fatema ', '01941724660', 'delivery', 'online', 'dgfdhfjg', 590.00, 0.00, NULL, 0.00, 0.00, 30.00, 620.00, 'SSLZ', 'pending', 'unpaid', 'Delivery time: ASAP (20–30 min)', NULL, '2026-06-10 17:19:01', NULL),
(105, 11, 'ORD-1060', 'momo', '1234567879', 'delivery', 'online', 'dhaka', 620.00, 200.00, 'WELCOME', 0.00, 0.00, 30.00, 450.00, 'CASH', 'pending', 'unpaid', 'Delivery time: ASAP (20–30 min)', NULL, '2026-06-14 17:02:19', NULL),
(106, NULL, 'ORD-20260615215923', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 380.00, 0.00, NULL, 11.40, 38.00, 0.00, 429.40, NULL, 'paid', 'paid', NULL, 11, '2026-06-15 21:59:23', NULL),
(107, NULL, 'ORD-20260617165557', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 520.00, 0.00, NULL, 15.60, 52.00, 0.00, 587.60, NULL, 'paid', 'paid', NULL, 11, '2026-06-17 16:55:57', NULL),
(108, NULL, 'ORD-20260617165603', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 410.00, 0.00, NULL, 12.30, 41.00, 0.00, 463.30, NULL, 'paid', 'paid', NULL, 11, '2026-06-17 16:56:03', NULL),
(109, NULL, 'ORD-20260617165616', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 320.00, 0.00, NULL, 9.60, 32.00, 0.00, 361.60, NULL, 'paid', 'paid', NULL, 11, '2026-06-17 16:56:16', NULL),
(110, NULL, 'ORD-20260618064334', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 340.00, 0.00, NULL, 10.20, 34.00, 0.00, 384.20, NULL, 'paid', 'paid', NULL, 11, '2026-06-18 06:43:34', NULL),
(111, NULL, 'ORD-20260618064339', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 310.00, 0.00, NULL, 9.30, 31.00, 0.00, 350.30, NULL, 'paid', 'paid', NULL, 11, '2026-06-18 06:43:39', NULL),
(112, NULL, 'ORD-20260618064345', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 160.00, 0.00, NULL, 4.80, 16.00, 0.00, 180.80, NULL, 'paid', 'paid', NULL, 11, '2026-06-18 06:43:45', NULL),
(113, NULL, 'ORD-20260624062603', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 310.00, 0.00, NULL, 9.30, 31.00, 0.00, 350.30, NULL, 'paid', 'paid', NULL, 11, '2026-06-24 06:26:03', NULL),
(114, NULL, 'ORD-20260624062612', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 310.00, 0.00, NULL, 9.30, 31.00, 0.00, 350.30, NULL, 'paid', 'paid', NULL, 11, '2026-06-24 06:26:12', NULL),
(115, NULL, 'ORD-20260624062623', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 510.00, 0.00, NULL, 15.30, 51.00, 0.00, 576.30, NULL, 'paid', 'paid', NULL, 11, '2026-06-24 06:26:23', NULL),
(116, NULL, 'ORD-20260625103633', 'Walk-in Customer', NULL, 'takeaway', 'pos', NULL, 310.00, 0.00, NULL, 9.30, 31.00, 0.00, 350.30, NULL, 'paid', 'paid', NULL, 11, '2026-06-25 10:36:33', NULL),
(117, 5, 'ORD-1072', 'Fatema ', '01941724660', 'delivery', 'online', 'chasara', 270.00, 0.00, NULL, 0.00, 0.00, 30.00, 300.00, 'CASH', 'accepted', 'unpaid', 'Delivery time: ASAP (20–30 min)', NULL, '2026-06-28 01:46:51', '2026-06-28 01:47:19');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `menu_item_id` int(11) NOT NULL,
  `item_name` varchar(150) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `menu_item_id`, `item_name`, `quantity`, `price`, `total`, `note`, `created_at`) VALUES
(55, 43, 4, NULL, 1, 180.00, 180.00, NULL, '2026-04-01 11:20:00'),
(56, 43, 6, NULL, 1, 120.00, 120.00, NULL, '2026-04-01 11:20:00'),
(57, 44, 5, NULL, 1, 220.00, 220.00, NULL, '2026-04-03 14:10:00'),
(58, 44, 10, NULL, 1, 200.00, 200.00, NULL, '2026-04-03 14:10:00'),
(59, 45, 8, NULL, 1, 100.00, 100.00, NULL, '2026-04-06 17:30:00'),
(60, 45, 9, NULL, 1, 160.00, 160.00, NULL, '2026-04-06 17:30:00'),
(61, 46, 4, NULL, 2, 180.00, 360.00, NULL, '2026-04-10 13:45:00'),
(62, 46, 6, NULL, 1, 120.00, 120.00, NULL, '2026-04-10 13:45:00'),
(63, 46, 7, NULL, 1, 60.00, 60.00, NULL, '2026-04-10 13:45:00'),
(64, 47, 12, NULL, 1, 90.00, 90.00, NULL, '2026-04-14 18:20:00'),
(65, 47, 13, NULL, 2, 150.00, 300.00, NULL, '2026-04-14 18:20:00'),
(66, 48, 5, NULL, 2, 220.00, 440.00, NULL, '2026-04-18 19:15:00'),
(67, 48, 10, NULL, 1, 200.00, 200.00, NULL, '2026-04-18 19:15:00'),
(68, 48, 11, NULL, 1, 80.00, 80.00, NULL, '2026-04-18 19:15:00'),
(69, 49, 9, NULL, 2, 160.00, 320.00, NULL, '2026-04-22 12:40:00'),
(70, 49, 6, NULL, 1, 120.00, 120.00, NULL, '2026-04-22 12:40:00'),
(71, 49, 12, NULL, 1, 40.00, 40.00, NULL, '2026-04-22 12:40:00'),
(72, 50, 4, NULL, 1, 180.00, 180.00, NULL, '2026-04-25 16:50:00'),
(73, 50, 5, NULL, 1, 220.00, 220.00, NULL, '2026-04-25 16:50:00'),
(74, 50, 13, NULL, 1, 150.00, 150.00, NULL, '2026-04-25 16:50:00'),
(75, 50, 8, NULL, 1, 100.00, 100.00, NULL, '2026-04-25 16:50:00'),
(76, 51, 14, NULL, 2, 160.00, 320.00, NULL, '2026-04-27 20:05:00'),
(77, 51, 7, NULL, 1, 90.00, 90.00, NULL, '2026-04-27 20:05:00'),
(78, 51, 11, NULL, 1, 100.00, 100.00, NULL, '2026-04-27 20:05:00'),
(79, 52, 4, NULL, 2, 180.00, 360.00, NULL, '2026-04-28 15:25:00'),
(80, 52, 5, NULL, 1, 220.00, 220.00, NULL, '2026-04-28 15:25:00'),
(81, 52, 10, NULL, 1, 200.00, 200.00, NULL, '2026-04-28 15:25:00'),
(82, 52, 15, NULL, 1, 70.00, 70.00, NULL, '2026-04-28 15:25:00'),
(86, 53, 13, NULL, 2, 150.00, 300.00, NULL, '2026-04-28 07:47:57'),
(87, 53, 14, NULL, 2, 160.00, 320.00, NULL, '2026-04-28 07:47:57'),
(88, 53, 15, NULL, 1, 120.00, 120.00, NULL, '2026-04-28 07:47:57'),
(89, 54, 13, NULL, 1, 150.00, 150.00, NULL, '2026-04-28 08:39:33'),
(90, 54, 14, NULL, 1, 160.00, 160.00, NULL, '2026-04-28 08:39:33'),
(91, 55, 15, NULL, 2, 120.00, 240.00, NULL, '2026-04-28 09:07:58'),
(92, 55, 14, NULL, 1, 160.00, 160.00, NULL, '2026-04-28 09:07:58'),
(93, 55, 11, NULL, 1, 80.00, 80.00, NULL, '2026-04-28 09:07:58'),
(94, 56, 13, NULL, 1, 150.00, 150.00, NULL, '2026-04-28 13:37:10'),
(95, 56, 12, NULL, 1, 90.00, 90.00, NULL, '2026-04-28 13:37:10'),
(96, 57, 7, NULL, 4, 90.00, 360.00, NULL, '2026-04-28 18:03:07'),
(97, 57, 8, NULL, 4, 100.00, 400.00, NULL, '2026-04-28 18:03:07'),
(98, 57, 5, NULL, 3, 220.00, 660.00, NULL, '2026-04-28 18:03:07'),
(99, 57, 4, NULL, 3, 180.00, 540.00, NULL, '2026-04-28 18:03:07'),
(100, 57, 6, NULL, 2, 120.00, 240.00, NULL, '2026-04-28 18:03:07'),
(101, 57, 9, NULL, 3, 160.00, 480.00, NULL, '2026-04-28 18:03:07'),
(102, 57, 10, NULL, 1, 200.00, 200.00, NULL, '2026-04-28 18:03:07'),
(103, 57, 11, NULL, 1, 80.00, 80.00, NULL, '2026-04-28 18:03:07'),
(104, 57, 12, NULL, 1, 90.00, 90.00, NULL, '2026-04-28 18:03:07'),
(105, 57, 15, NULL, 1, 120.00, 120.00, NULL, '2026-04-28 18:03:07'),
(106, 57, 14, NULL, 1, 160.00, 160.00, NULL, '2026-04-28 18:03:07'),
(107, 57, 13, NULL, 1, 150.00, 150.00, NULL, '2026-04-28 18:03:07'),
(108, 58, 15, NULL, 1, 120.00, 120.00, NULL, '2026-04-29 05:01:43'),
(109, 58, 10, NULL, 1, 200.00, 200.00, NULL, '2026-04-29 05:01:43'),
(110, 59, 6, NULL, 1, 120.00, 120.00, NULL, '2026-04-29 05:44:24'),
(111, 59, 5, NULL, 1, 220.00, 220.00, NULL, '2026-04-29 05:44:24'),
(112, 59, 9, NULL, 1, 160.00, 160.00, NULL, '2026-04-29 05:44:24'),
(113, 60, 15, NULL, 1, 120.00, 120.00, NULL, '2026-04-29 08:11:14'),
(117, 64, 15, NULL, 1, 120.00, 120.00, NULL, '2026-04-29 19:54:33'),
(118, 64, 10, NULL, 1, 200.00, 200.00, NULL, '2026-04-29 19:54:33'),
(119, 64, 8, NULL, 1, 100.00, 100.00, NULL, '2026-04-29 19:54:33'),
(120, 64, 4, NULL, 1, 180.00, 180.00, NULL, '2026-04-29 19:54:33'),
(121, 65, 15, NULL, 1, 120.00, 120.00, NULL, '2026-04-29 20:12:40'),
(122, 65, 11, NULL, 1, 80.00, 80.00, NULL, '2026-04-29 20:12:40'),
(123, 65, 8, NULL, 1, 100.00, 100.00, NULL, '2026-04-29 20:12:40'),
(124, 65, 9, NULL, 1, 160.00, 160.00, NULL, '2026-04-29 20:12:40'),
(125, 65, 5, NULL, 1, 220.00, 220.00, NULL, '2026-04-29 20:12:40'),
(126, 65, 4, NULL, 1, 180.00, 180.00, NULL, '2026-04-29 20:12:40'),
(127, 66, 15, NULL, 1, 120.00, 120.00, NULL, '2026-04-30 09:26:30'),
(128, 66, 14, NULL, 1, 160.00, 160.00, NULL, '2026-04-30 09:26:30'),
(129, 66, 8, NULL, 1, 100.00, 100.00, NULL, '2026-04-30 09:26:30'),
(130, 66, 7, NULL, 1, 90.00, 90.00, NULL, '2026-04-30 09:26:30'),
(131, 66, 9, NULL, 1, 160.00, 160.00, NULL, '2026-04-30 09:26:30'),
(132, 66, 12, NULL, 1, 90.00, 90.00, NULL, '2026-04-30 09:26:30'),
(133, 66, 6, NULL, 1, 120.00, 120.00, NULL, '2026-04-30 09:26:30'),
(134, 66, 5, NULL, 1, 220.00, 220.00, NULL, '2026-04-30 09:26:30'),
(135, 66, 4, NULL, 1, 180.00, 180.00, NULL, '2026-04-30 09:26:30'),
(136, 67, 10, NULL, 1, 200.00, 200.00, NULL, '2026-04-30 09:28:59'),
(137, 67, 8, NULL, 1, 100.00, 100.00, NULL, '2026-04-30 09:28:59'),
(138, 67, 9, NULL, 1, 160.00, 160.00, NULL, '2026-04-30 09:28:59'),
(139, 67, 12, NULL, 1, 90.00, 90.00, NULL, '2026-04-30 09:28:59'),
(140, 68, 13, NULL, 1, 150.00, 150.00, NULL, '2026-05-04 08:48:30'),
(141, 68, 14, NULL, 1, 160.00, 160.00, NULL, '2026-05-04 08:48:30'),
(142, 68, 15, NULL, 1, 120.00, 120.00, NULL, '2026-05-04 08:48:30'),
(143, 69, 12, NULL, 1, 90.00, 90.00, NULL, '2026-05-04 08:56:24'),
(144, 69, 9, NULL, 1, 160.00, 160.00, NULL, '2026-05-04 08:56:24'),
(145, 69, 8, NULL, 1, 100.00, 100.00, NULL, '2026-05-04 08:56:24'),
(146, 69, 4, NULL, 2, 180.00, 360.00, NULL, '2026-05-04 08:56:24'),
(147, 70, 15, NULL, 1, 120.00, 120.00, NULL, '2026-05-04 11:13:59'),
(148, 70, 10, NULL, 1, 200.00, 200.00, NULL, '2026-05-04 11:13:59'),
(149, 71, 15, NULL, 1, 120.00, 120.00, NULL, '2026-05-05 09:04:22'),
(150, 71, 10, NULL, 1, 200.00, 200.00, NULL, '2026-05-05 09:04:22'),
(154, 72, 4, NULL, 2, 180.00, 360.00, NULL, '2026-05-19 00:47:17'),
(155, 73, 4, NULL, 2, 180.00, 360.00, NULL, '2026-05-19 01:03:07'),
(156, 74, 14, NULL, 1, 160.00, 160.00, NULL, '2026-06-02 09:21:14'),
(157, 74, 10, NULL, 1, 200.00, 200.00, NULL, '2026-06-02 09:21:14'),
(158, 75, 6, NULL, 1, 120.00, 120.00, NULL, '2026-06-02 09:21:49'),
(159, 75, 8, NULL, 1, 100.00, 100.00, NULL, '2026-06-02 09:21:49'),
(160, 75, 5, NULL, 1, 220.00, 220.00, NULL, '2026-06-02 09:21:49'),
(161, 76, 15, NULL, 1, 120.00, 120.00, NULL, '2026-06-02 09:22:52'),
(162, 76, 10, NULL, 1, 200.00, 200.00, NULL, '2026-06-02 09:22:52'),
(163, 77, 15, NULL, 1, 120.00, 120.00, NULL, '2026-06-03 09:05:31'),
(164, 77, 4, NULL, 1, 180.00, 180.00, NULL, '2026-06-03 09:05:31'),
(184, 78, 9, NULL, 2, 160.00, 320.00, NULL, '2026-06-07 17:44:30'),
(185, 79, 9, NULL, 2, 160.00, 320.00, NULL, '2026-06-07 17:45:44'),
(186, 79, 15, NULL, 1, 120.00, 120.00, NULL, '2026-06-07 17:45:44'),
(187, 79, 13, NULL, 1, 150.00, 150.00, NULL, '2026-06-07 17:45:44'),
(188, 80, 10, NULL, 1, 200.00, 200.00, NULL, '2026-06-07 17:48:57'),
(189, 80, 6, NULL, 1, 120.00, 120.00, NULL, '2026-06-07 17:48:57'),
(190, 80, 4, NULL, 1, 180.00, 180.00, NULL, '2026-06-07 17:48:57'),
(191, 81, 9, NULL, 1, 160.00, 160.00, NULL, '2026-06-07 17:49:10'),
(192, 81, 15, NULL, 1, 120.00, 120.00, NULL, '2026-06-07 17:49:10'),
(193, 81, 13, NULL, 1, 150.00, 150.00, NULL, '2026-06-07 17:49:10'),
(194, 82, 9, NULL, 1, 160.00, 160.00, NULL, '2026-06-07 17:49:32'),
(195, 82, 15, NULL, 1, 120.00, 120.00, NULL, '2026-06-07 17:49:32'),
(196, 82, 13, NULL, 1, 150.00, 150.00, NULL, '2026-06-07 17:49:32'),
(197, 83, 15, NULL, 1, 120.00, 120.00, NULL, '2026-06-07 18:07:19'),
(198, 83, 13, NULL, 1, 150.00, 150.00, NULL, '2026-06-07 18:07:19'),
(199, 84, 9, ' Crispy golden potato fries', 1, 160.00, 160.00, NULL, '2026-06-07 18:57:36'),
(200, 84, 11, 'Ice Cream', 1, 80.00, 80.00, NULL, '2026-06-07 18:57:36'),
(201, 84, 8, 'French Fries', 1, 100.00, 100.00, NULL, '2026-06-07 18:57:36'),
(202, 85, 9, ' Crispy golden potato fries', 1, 160.00, 160.00, NULL, '2026-06-07 23:20:32'),
(203, 85, 15, 'Americano', 1, 120.00, 120.00, NULL, '2026-06-07 23:20:32'),
(204, 86, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 01:53:14'),
(205, 86, 13, 'Cappuccino', 1, 150.00, 150.00, NULL, '2026-06-08 01:53:14'),
(206, 87, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 01:53:35'),
(207, 87, 13, 'Cappuccino', 1, 150.00, 150.00, NULL, '2026-06-08 01:53:35'),
(208, 88, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 01:54:08'),
(209, 88, 13, 'Cappuccino', 1, 150.00, 150.00, NULL, '2026-06-08 01:54:08'),
(210, 89, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 01:59:14'),
(211, 90, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 02:04:28'),
(212, 91, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 02:08:26'),
(213, 92, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 02:11:49'),
(214, 93, 10, 'Chocolate Cake', 1, 200.00, 200.00, NULL, '2026-06-08 02:24:37'),
(215, 93, 6, 'Cold Coffee', 1, 120.00, 120.00, NULL, '2026-06-08 02:24:37'),
(216, 94, 9, ' Crispy golden potato fries', 1, 160.00, 160.00, NULL, '2026-06-08 02:49:41'),
(217, 94, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 02:49:41'),
(218, 94, 8, 'French Fries', 1, 100.00, 100.00, NULL, '2026-06-08 02:49:41'),
(219, 94, 14, 'Latte', 1, 160.00, 160.00, NULL, '2026-06-08 02:49:41'),
(220, 95, 15, 'Americano', 1, 120.00, 120.00, NULL, '2026-06-08 13:31:14'),
(221, 95, 10, 'Chocolate Cake', 1, 200.00, 200.00, NULL, '2026-06-08 13:31:14'),
(222, 96, 9, ' Crispy golden potato fries', 1, 160.00, 160.00, NULL, '2026-06-08 13:43:51'),
(223, 96, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-08 13:43:51'),
(224, 97, 10, NULL, 3, 200.00, 600.00, NULL, '2026-06-09 12:14:48'),
(225, 97, 11, NULL, 1, 80.00, 80.00, NULL, '2026-06-09 12:14:48'),
(226, 98, 10, 'Chocolate Cake', 4, 200.00, 800.00, NULL, '2026-06-09 12:19:17'),
(227, 99, 10, 'Chocolate Cake', 2, 200.00, 400.00, NULL, '2026-06-09 12:20:32'),
(238, 100, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-10 00:29:56'),
(239, 101, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-10 00:30:06'),
(240, 102, 5, ' Beef Burger', 1, 220.00, 220.00, NULL, '2026-06-10 00:30:55'),
(241, 102, 7, 'Lemonade', 1, 90.00, 90.00, NULL, '2026-06-10 00:30:55'),
(242, 103, 15, 'Americano', 3, 120.00, 360.00, NULL, '2026-06-10 01:16:46'),
(243, 104, 9, 'Chicken Nuggets', 1, 160.00, 160.00, NULL, '2026-06-10 17:19:01'),
(244, 104, 15, 'Americano', 1, 120.00, 120.00, NULL, '2026-06-10 17:19:01'),
(245, 104, 13, 'Cappuccino', 1, 150.00, 150.00, NULL, '2026-06-10 17:19:01'),
(246, 104, 22, 'Caramel Macchiato', 1, 160.00, 160.00, NULL, '2026-06-10 17:19:01'),
(247, 105, 24, 'Spaghetti Alfredo Pasta', 1, 300.00, 300.00, NULL, '2026-06-14 17:02:19'),
(248, 105, 15, 'Americano', 1, 120.00, 120.00, NULL, '2026-06-14 17:02:19'),
(249, 105, 10, 'Chocolate Cake', 1, 200.00, 200.00, NULL, '2026-06-14 17:02:19'),
(250, 106, 23, NULL, 1, 220.00, 220.00, NULL, '2026-06-15 21:59:23'),
(251, 106, 22, NULL, 1, 160.00, 160.00, NULL, '2026-06-15 21:59:23'),
(252, 107, 24, NULL, 1, 300.00, 300.00, NULL, '2026-06-17 16:55:57'),
(253, 107, 23, NULL, 1, 220.00, 220.00, NULL, '2026-06-17 16:55:57'),
(254, 108, 5, NULL, 1, 220.00, 220.00, NULL, '2026-06-17 16:56:03'),
(255, 108, 8, NULL, 1, 100.00, 100.00, NULL, '2026-06-17 16:56:03'),
(256, 108, 7, NULL, 1, 90.00, 90.00, NULL, '2026-06-17 16:56:03'),
(257, 109, 9, NULL, 1, 160.00, 160.00, NULL, '2026-06-17 16:56:16'),
(258, 109, 14, NULL, 1, 160.00, 160.00, NULL, '2026-06-17 16:56:16'),
(259, 110, 23, NULL, 1, 220.00, 220.00, NULL, '2026-06-18 06:43:34'),
(260, 110, 15, NULL, 1, 120.00, 120.00, NULL, '2026-06-18 06:43:34'),
(261, 111, 5, NULL, 1, 220.00, 220.00, NULL, '2026-06-18 06:43:39'),
(262, 111, 7, NULL, 1, 90.00, 90.00, NULL, '2026-06-18 06:43:39'),
(263, 112, 9, NULL, 1, 160.00, 160.00, NULL, '2026-06-18 06:43:45'),
(264, 113, 22, NULL, 1, 160.00, 160.00, NULL, '2026-06-24 06:26:03'),
(265, 113, 13, NULL, 1, 150.00, 150.00, NULL, '2026-06-24 06:26:03'),
(266, 114, 6, NULL, 1, 120.00, 120.00, NULL, '2026-06-24 06:26:12'),
(267, 114, 7, NULL, 1, 90.00, 90.00, NULL, '2026-06-24 06:26:12'),
(268, 114, 8, NULL, 1, 100.00, 100.00, NULL, '2026-06-24 06:26:12'),
(269, 115, 5, NULL, 1, 220.00, 220.00, NULL, '2026-06-24 06:26:23'),
(270, 115, 7, NULL, 1, 90.00, 90.00, NULL, '2026-06-24 06:26:23'),
(271, 115, 10, NULL, 1, 200.00, 200.00, NULL, '2026-06-24 06:26:23'),
(272, 116, 6, NULL, 1, 120.00, 120.00, NULL, '2026-06-25 10:36:33'),
(273, 116, 7, NULL, 1, 90.00, 90.00, NULL, '2026-06-25 10:36:33'),
(274, 116, 8, NULL, 1, 100.00, 100.00, NULL, '2026-06-25 10:36:33'),
(275, 117, 13, 'Cappuccino', 1, 150.00, 150.00, NULL, '2026-06-28 01:46:51'),
(276, 117, 15, 'Americano', 1, 120.00, 120.00, NULL, '2026-06-28 01:46:51');

-- --------------------------------------------------------

--
-- Table structure for table `order_status_history`
--

CREATE TABLE `order_status_history` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `status` varchar(50) NOT NULL,
  `note` text DEFAULT NULL,
  `changed_by` int(11) DEFAULT NULL,
  `changed_by_type` enum('admin','customer','system') DEFAULT 'system',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_status_history`
--

INSERT INTO `order_status_history` (`id`, `order_id`, `status`, `note`, `changed_by`, `changed_by_type`, `created_at`) VALUES
(5, 72, 'pending', 'Online order placed', NULL, 'customer', '2026-05-18 18:47:17'),
(6, 73, 'pending', 'Online order placed', NULL, 'customer', '2026-05-18 19:03:07'),
(14, 78, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 11:44:30'),
(15, 79, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 11:45:44'),
(16, 80, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 11:48:57'),
(17, 81, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 11:49:10'),
(18, 82, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 11:49:32'),
(19, 83, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 12:07:19'),
(20, 84, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 12:57:36'),
(21, 85, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 17:20:32'),
(22, 86, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 19:53:14'),
(23, 87, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 19:53:35'),
(24, 88, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 19:54:08'),
(25, 89, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 19:59:14'),
(26, 90, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 20:04:28'),
(27, 91, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 20:08:26'),
(28, 92, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 20:11:49'),
(29, 93, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 20:24:37'),
(30, 94, 'pending', 'Online order placed', NULL, 'customer', '2026-06-07 20:49:41'),
(31, 94, 'accepted', 'Online payment completed successfully via SSLCommerz', NULL, 'system', '2026-06-07 20:50:03'),
(32, 95, 'pending', 'Online order placed', NULL, 'customer', '2026-06-08 07:31:14'),
(33, 96, 'pending', 'Online order placed', NULL, 'customer', '2026-06-08 13:43:51'),
(34, 98, 'pending', 'Online order placed', NULL, 'customer', '2026-06-09 12:19:17'),
(35, 99, 'pending', 'Online order placed', NULL, 'customer', '2026-06-09 12:20:32'),
(36, 99, 'accepted', 'Online payment completed successfully via SSLCommerz', NULL, 'system', '2026-06-09 12:20:58'),
(42, 100, 'pending', 'Online order placed', NULL, 'customer', '2026-06-10 00:29:56'),
(43, 101, 'pending', 'Online order placed', NULL, 'customer', '2026-06-10 00:30:06'),
(44, 102, 'pending', 'Online order placed', NULL, 'customer', '2026-06-10 00:30:55'),
(45, 103, 'pending', 'Online order placed', NULL, 'customer', '2026-06-10 01:16:46'),
(46, 104, 'pending', 'Online order placed', NULL, 'customer', '2026-06-10 17:19:01'),
(47, 105, 'pending', 'Online order placed', NULL, 'customer', '2026-06-14 17:02:19'),
(48, 117, 'pending', 'Online order placed', NULL, 'customer', '2026-06-28 01:46:51'),
(49, 117, 'accepted', '', 11, 'admin', '2026-06-28 01:47:19');

-- --------------------------------------------------------

--
-- Table structure for table `order_status_logs`
--

CREATE TABLE `order_status_logs` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `old_status` varchar(50) DEFAULT NULL,
  `new_status` varchar(50) NOT NULL,
  `changed_by` int(11) DEFAULT NULL,
  `changed_by_role` varchar(50) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_status_logs`
--

INSERT INTO `order_status_logs` (`id`, `order_id`, `old_status`, `new_status`, `changed_by`, `changed_by_role`, `note`, `created_at`) VALUES
(1, 83, 'pending', 'accepted', 8, 'Manager', '', '2026-06-07 12:41:18'),
(2, 81, 'pending', 'accepted', 8, 'Manager', '', '2026-06-07 12:41:24'),
(3, 82, 'pending', 'accepted', 8, 'Manager', '', '2026-06-07 12:41:26'),
(4, 81, 'accepted', 'preparing', 8, 'Manager', '', '2026-06-07 12:41:45'),
(5, 83, 'accepted', 'preparing', 8, 'Manager', '', '2026-06-07 12:41:55'),
(6, 83, 'preparing', 'ready', 8, 'Manager', '', '2026-06-07 12:42:03'),
(7, 83, 'ready', 'completed', 8, 'Manager', '', '2026-06-07 12:42:05'),
(8, 81, 'preparing', 'ready', 8, 'Manager', '', '2026-06-07 12:42:14'),
(9, 81, 'ready', 'completed', 8, 'Manager', '', '2026-06-07 12:42:16'),
(10, 82, 'accepted', 'preparing', 8, 'Manager', '', '2026-06-07 12:42:21'),
(11, 82, 'preparing', 'ready', 8, 'Manager', '', '2026-06-07 12:42:22'),
(12, 82, 'ready', 'completed', 8, 'Manager', '', '2026-06-07 12:42:23'),
(13, 80, 'pending', 'accepted', 8, 'Manager', '', '2026-06-07 12:42:26'),
(14, 80, 'accepted', 'preparing', 8, 'Manager', '', '2026-06-07 12:42:29'),
(15, 79, 'pending', 'accepted', 8, 'Manager', '', '2026-06-07 12:42:30'),
(16, 84, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-07 12:57:36'),
(17, 85, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-07 17:20:32'),
(18, 85, 'pending', 'accepted', 8, 'Manager', '', '2026-06-07 17:21:06'),
(19, 84, 'pending', 'accepted', 8, 'Manager', '', '2026-06-07 17:21:09'),
(20, 85, 'accepted', 'preparing', 8, 'Manager', '', '2026-06-07 17:21:17'),
(21, 85, 'preparing', 'ready', 8, 'Manager', '', '2026-06-07 17:21:20'),
(22, 85, 'ready', 'completed', 8, 'Manager', '', '2026-06-07 17:21:21'),
(23, 80, 'preparing', 'ready', 8, 'Manager', '', '2026-06-07 17:21:26'),
(24, 80, 'ready', 'completed', 8, 'Manager', '', '2026-06-07 17:21:27'),
(25, 86, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-07 19:53:14'),
(26, 87, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-07 19:53:35'),
(27, 88, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-07 19:54:08'),
(28, 89, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-07 19:59:14'),
(29, 90, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-07 20:04:28'),
(30, 91, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-07 20:08:26'),
(31, 92, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-07 20:11:49'),
(32, 93, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-07 20:24:37'),
(33, 94, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-07 20:49:41'),
(34, 94, 'pending', 'accepted', NULL, 'system', 'Online payment completed successfully via SSLCommerz', '2026-06-07 20:50:03'),
(35, 95, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-08 07:31:14'),
(36, 95, 'pending', 'accepted', 12, 'Cashier', '', '2026-06-08 07:32:33'),
(37, 95, 'accepted', 'preparing', 12, 'Cashier', '', '2026-06-08 07:32:40'),
(38, 95, 'preparing', 'ready', 12, 'Cashier', '', '2026-06-08 07:32:42'),
(39, 95, 'ready', 'completed', 12, 'Cashier', '', '2026-06-08 07:32:44'),
(40, 96, NULL, 'pending', 8, 'customer', 'Online order placed', '2026-06-08 13:43:51'),
(41, 96, 'pending', 'accepted', 12, 'Cashier', '', '2026-06-08 13:44:20'),
(42, 93, 'pending', 'accepted', 12, 'Cashier', '', '2026-06-08 13:44:37'),
(43, 96, 'accepted', 'preparing', 12, 'Cashier', '', '2026-06-08 13:44:46'),
(44, 96, 'preparing', 'ready', 12, 'Cashier', '', '2026-06-08 13:44:50'),
(45, 96, 'ready', 'completed', 12, 'Cashier', '', '2026-06-08 13:44:55'),
(46, 98, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-09 12:19:17'),
(47, 99, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-09 12:20:32'),
(48, 99, 'pending', 'accepted', NULL, 'system', 'Online payment completed successfully via SSLCommerz', '2026-06-09 12:20:58'),
(54, 100, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-10 00:29:56'),
(55, 101, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-10 00:30:06'),
(56, 102, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-10 00:30:55'),
(57, 102, 'pending', 'accepted', 11, 'Admin', '', '2026-06-10 00:31:17'),
(58, 102, 'accepted', 'preparing', 11, 'Admin', '', '2026-06-10 00:31:19'),
(59, 102, 'preparing', 'ready', 11, 'Admin', '', '2026-06-10 00:31:20'),
(60, 102, 'ready', 'completed', 11, 'Admin', '', '2026-06-10 00:31:22'),
(61, 101, 'pending', 'cancelled', NULL, 'Admin', 'Test cancel', '2026-06-10 00:34:48'),
(62, 100, 'pending', 'cancelled', NULL, 'Admin', 'Cashier test', '2026-06-10 00:35:54'),
(63, 98, 'pending', 'cancelled', 11, 'Admin', '', '2026-06-10 01:15:56'),
(64, 103, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-10 01:16:46'),
(65, 103, 'pending', 'cancelled', 11, 'Admin', 'abcd', '2026-06-10 01:17:10'),
(66, 104, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-10 17:19:01'),
(67, 105, NULL, 'pending', 11, 'customer', 'Online order placed', '2026-06-14 17:02:19'),
(68, 72, 'pending', 'cancelled', 11, 'Admin', '', '2026-06-27 23:40:47'),
(69, 73, 'pending', 'cancelled', 11, 'Admin', '', '2026-06-27 23:40:50'),
(70, 117, NULL, 'pending', 5, 'customer', 'Online order placed', '2026-06-28 01:46:51'),
(71, 117, 'pending', 'accepted', 11, 'Admin', '', '2026-06-28 01:47:19');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `payment_method_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `paid_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `payment_method_id`, `amount`, `paid_at`) VALUES
(37, 43, 5, 300.00, '2026-04-01 11:20:00'),
(38, 44, 5, 420.00, '2026-04-03 14:10:00'),
(39, 45, 5, 260.00, '2026-04-06 17:30:00'),
(40, 46, 5, 540.00, '2026-04-10 13:45:00'),
(41, 47, 5, 390.00, '2026-04-14 18:20:00'),
(42, 48, 5, 720.00, '2026-04-18 19:15:00'),
(43, 49, 5, 480.00, '2026-04-22 12:40:00'),
(44, 50, 5, 650.00, '2026-04-25 16:50:00'),
(45, 51, 5, 510.00, '2026-04-27 20:05:00'),
(46, 52, 5, 850.00, '2026-04-28 15:25:00'),
(52, 53, 5, 740.00, '2026-04-28 07:47:57'),
(53, 54, 5, 350.30, '2026-04-28 08:39:33'),
(54, 55, 5, 542.40, '2026-04-28 09:07:58'),
(55, 56, 6, 271.20, '2026-04-28 13:37:10'),
(56, 57, 7, 3932.40, '2026-04-28 18:03:07'),
(57, 58, 7, 361.60, '2026-04-29 05:01:43'),
(58, 59, 8, 565.00, '2026-04-29 05:44:24'),
(59, 60, 5, 135.60, '2026-04-29 08:11:14'),
(63, 64, 6, 678.00, '2026-04-29 19:54:33'),
(64, 65, 6, 971.80, '2026-04-29 20:12:40'),
(65, 66, 6, 1401.20, '2026-04-30 09:26:30'),
(66, 67, 7, 621.50, '2026-04-30 09:28:59'),
(67, 68, 5, 485.90, '2026-05-04 08:48:30'),
(68, 69, 5, 802.30, '2026-05-04 08:56:24'),
(69, 70, 6, 361.60, '2026-05-04 11:13:59'),
(70, 71, 5, 361.60, '2026-05-05 09:04:22'),
(71, 74, 5, 406.80, '2026-06-02 09:21:14'),
(72, 75, 5, 497.20, '2026-06-02 09:21:49'),
(73, 76, 5, 361.60, '2026-06-02 09:22:52'),
(74, 77, 5, 339.00, '2026-06-03 09:05:31'),
(75, 78, 5, 350.00, NULL),
(76, 79, 5, 620.00, NULL),
(77, 80, 6, 530.00, '2026-06-07 11:48:57'),
(78, 81, 5, 460.00, NULL),
(79, 82, 5, 460.00, '2026-06-07 11:49:32'),
(80, 83, 7, 300.00, '2026-06-07 12:07:19'),
(81, 84, 7, 370.00, '2026-06-07 12:57:36'),
(82, 85, 6, 310.00, '2026-06-07 17:20:32'),
(83, 86, 6, 400.00, NULL),
(84, 87, 6, 400.00, NULL),
(85, 88, 5, 400.00, NULL),
(86, 89, 6, 250.00, NULL),
(87, 90, 6, 250.00, NULL),
(88, 91, 6, 250.00, NULL),
(89, 92, 6, 250.00, NULL),
(90, 93, 5, 350.00, NULL),
(91, 94, 6, 670.00, '2026-06-07 20:50:03'),
(92, 95, 5, 350.00, NULL),
(93, 96, 5, 410.00, '2026-06-08 13:44:55'),
(94, 97, 7, 768.40, '2026-06-09 12:14:48'),
(95, 98, 6, 830.00, NULL),
(96, 99, 6, 430.00, '2026-06-09 12:20:58'),
(102, 100, 5, 250.00, NULL),
(103, 101, 5, 250.00, NULL),
(104, 102, 5, 309.00, '2026-06-10 00:31:22'),
(105, 103, 5, 390.00, NULL),
(106, 104, 6, 620.00, NULL),
(107, 105, 5, 450.00, NULL),
(108, 106, 5, 429.40, '2026-06-15 21:59:23'),
(109, 107, 5, 587.60, '2026-06-17 16:55:57'),
(110, 108, 5, 463.30, '2026-06-17 16:56:03'),
(111, 109, 5, 361.60, '2026-06-17 16:56:16'),
(112, 110, 5, 384.20, '2026-06-18 06:43:34'),
(113, 111, 5, 350.30, '2026-06-18 06:43:39'),
(114, 112, 5, 180.80, '2026-06-18 06:43:45'),
(115, 113, 5, 350.30, '2026-06-24 06:26:03'),
(116, 114, 5, 350.30, '2026-06-24 06:26:12'),
(117, 115, 5, 576.30, '2026-06-24 06:26:23'),
(118, 116, 5, 350.30, '2026-06-25 10:36:33'),
(119, 117, 5, 300.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `status`, `created_at`) VALUES
(5, 'Cash', 'active', '2026-04-28 12:52:14'),
(6, 'Card', 'active', '2026-04-28 12:52:14'),
(7, 'bKash', 'active', '2026-04-28 12:52:14'),
(8, 'Nagad', 'active', '2026-04-28 12:52:14');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recipe_items`
--

CREATE TABLE `recipe_items` (
  `id` int(11) NOT NULL,
  `menu_item_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipe_items`
--

INSERT INTO `recipe_items` (`id`, `menu_item_id`, `ingredient_id`, `quantity`, `unit_id`, `created_at`) VALUES
(2, 14, 16, 0.20, 4, '2026-04-27 20:15:09'),
(3, 14, 15, 0.02, 2, '2026-04-27 20:15:25'),
(4, 8, 14, 0.20, 2, '2026-04-27 20:15:55'),
(5, 8, 19, 0.03, 4, '2026-04-27 20:16:04'),
(6, 4, 13, 0.15, 2, '2026-04-27 20:16:35'),
(7, 4, 17, 1.00, 1, '2026-04-27 20:16:42'),
(8, 4, 18, 1.00, 1, '2026-04-27 20:16:58'),
(9, 4, 22, 0.02, 2, '2026-04-28 04:54:05'),
(10, 4, 23, 0.02, 4, '2026-04-28 04:54:20'),
(11, 5, 20, 0.18, 2, '2026-04-28 04:54:37'),
(12, 5, 17, 1.00, 1, '2026-04-28 04:54:44'),
(13, 5, 18, 1.00, 1, '2026-04-28 04:54:53'),
(14, 5, 22, 0.02, 2, '2026-04-28 04:55:11'),
(15, 5, 23, 0.02, 4, '2026-04-28 04:55:31'),
(16, 6, 15, 0.02, 2, '2026-04-28 04:56:11'),
(17, 6, 16, 0.20, 4, '2026-04-28 04:56:25'),
(18, 6, 21, 0.02, 2, '2026-04-28 04:56:36'),
(19, 6, 31, 0.05, 2, '2026-04-28 04:57:45'),
(20, 7, 25, 0.05, 2, '2026-04-28 04:58:03'),
(21, 7, 21, 0.03, 2, '2026-04-28 04:58:14'),
(22, 7, 31, 0.05, 2, '2026-04-28 04:58:29'),
(23, 8, 24, 0.05, 2, '2026-04-28 04:58:59'),
(24, 9, 13, 0.15, 2, '2026-04-28 04:59:37'),
(25, 9, 26, 0.05, 2, '2026-04-28 04:59:44'),
(26, 9, 19, 0.04, 4, '2026-04-28 04:59:56'),
(27, 9, 23, 0.02, 2, '2026-04-28 05:00:06'),
(28, 10, 26, 0.10, 2, '2026-04-28 05:00:22'),
(29, 10, 21, 0.08, 2, '2026-04-28 05:00:33'),
(30, 10, 27, 2.00, 1, '2026-04-28 05:00:43'),
(31, 10, 28, 0.02, 2, '2026-04-28 05:00:52'),
(32, 10, 29, 0.05, 2, '2026-04-28 05:01:06'),
(33, 11, 16, 0.25, 4, '2026-04-28 05:01:23'),
(34, 11, 21, 0.05, 2, '2026-04-28 05:01:31'),
(35, 11, 30, 0.10, 4, '2026-04-28 05:01:44'),
(36, 13, 15, 0.02, 2, '2026-04-28 05:02:06'),
(37, 13, 16, 0.15, 4, '2026-04-28 05:02:17'),
(38, 12, 15, 0.02, 2, '2026-04-28 05:02:36'),
(39, 15, 15, 0.02, 2, '2026-04-28 05:02:59'),
(41, 17, 39, 0.03, 2, '2026-06-10 14:54:51'),
(42, 17, 16, 0.20, 4, '2026-06-10 14:55:06'),
(43, 17, 31, 0.15, 2, '2026-06-10 14:55:33'),
(44, 17, 21, 0.05, 2, '2026-06-10 14:56:03'),
(45, 17, 30, 0.20, 4, '2026-06-10 14:56:19'),
(46, 18, 15, 0.06, 2, '2026-06-10 14:56:46'),
(47, 18, 16, 0.20, 4, '2026-06-10 14:57:06'),
(48, 18, 31, 0.12, 2, '2026-06-10 14:57:38'),
(49, 18, 21, 0.05, 2, '2026-06-10 14:57:49'),
(50, 19, 15, 0.15, 2, '2026-06-10 14:58:14'),
(51, 19, 40, 0.02, 2, '2026-06-10 14:58:26'),
(52, 19, 31, 0.05, 2, '2026-06-10 14:58:42'),
(53, 19, 16, 0.05, 4, '2026-06-10 14:59:11'),
(54, 20, 41, 0.05, 2, '2026-06-10 14:59:29'),
(55, 20, 16, 0.15, 4, '2026-06-10 14:59:40'),
(56, 20, 42, 0.05, 4, '2026-06-10 14:59:49'),
(57, 20, 21, 0.05, 2, '2026-06-10 14:59:59'),
(58, 22, 15, 0.06, 2, '2026-06-10 15:00:46'),
(59, 22, 16, 0.10, 4, '2026-06-10 15:01:03'),
(60, 22, 16, 0.02, 4, '2026-06-10 15:01:22'),
(61, 22, 21, 0.15, 2, '2026-06-10 15:01:45'),
(63, 21, 26, 0.10, 2, '2026-06-10 15:03:08'),
(64, 21, 28, 0.15, 2, '2026-06-10 15:03:18'),
(65, 21, 21, 0.05, 2, '2026-06-10 15:03:30'),
(66, 21, 27, 0.05, 1, '2026-06-10 15:03:44'),
(67, 21, 29, 0.03, 2, '2026-06-10 15:04:01'),
(68, 21, 16, 0.05, 4, '2026-06-10 15:04:12'),
(69, 21, 48, 0.02, 2, '2026-06-10 15:04:22'),
(70, 23, 13, 0.15, 2, '2026-06-10 15:16:31'),
(71, 23, 17, 0.05, 1, '2026-06-10 15:16:48'),
(72, 23, 22, 0.15, 2, '2026-06-10 15:17:01'),
(73, 23, 37, 0.02, 2, '2026-06-10 15:17:13'),
(74, 23, 18, 2.00, 1, '2026-06-10 15:17:22'),
(75, 23, 45, 0.01, 2, '2026-06-10 15:17:42'),
(76, 23, 29, 0.05, 2, '2026-06-10 15:17:51'),
(77, 24, 49, 0.12, 2, '2026-06-10 15:25:04'),
(78, 24, 29, 0.03, 2, '2026-06-10 15:25:13'),
(79, 24, 51, 0.15, 4, '2026-06-10 15:25:42'),
(80, 24, 52, 0.03, 2, '2026-06-10 15:26:05'),
(81, 24, 53, 0.05, 2, '2026-06-10 15:26:22'),
(82, 24, 24, 0.02, 2, '2026-06-10 15:26:46'),
(83, 24, 50, 0.01, 2, '2026-06-10 15:27:03'),
(84, 24, 54, 0.02, 2, '2026-06-10 15:27:18');

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `reservation_date` date NOT NULL,
  `reservation_time` time NOT NULL,
  `guests` int(11) NOT NULL,
  `status` enum('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  `special_request` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `menu_item_id` int(11) DEFAULT NULL,
  `rating` tinyint(4) NOT NULL,
  `comment` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'Full access', '2026-04-27 09:38:23', NULL),
(2, 'Manager', 'Manage sales, inventory and reports', '2026-04-27 09:38:23', NULL),
(3, 'Cashier', 'Use POS and handle payments', '2026-04-27 09:38:23', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `restaurant_name` varchar(150) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `currency` varchar(20) DEFAULT '৳',
  `tax_percent` decimal(5,2) DEFAULT 0.00,
  `service_charge` decimal(5,2) DEFAULT 0.00,
  `receipt_footer` text DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `restaurant_name`, `phone`, `email`, `address`, `currency`, `tax_percent`, `service_charge`, `receipt_footer`, `logo`, `created_at`, `updated_at`) VALUES
(1, 'Demo Name', '01700000000', 'info@resturantname.com', 'Dhaka, Bangladesh', '৳', 3.00, 10.00, 'Thank you for visiting Kofi Co.', '1779456342_0ab968195ec0cf7b59cd.png', '2026-04-28 13:27:59', '2026-05-22 13:25:42');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `type` enum('purchase','sale','waste','adjustment_in','adjustment_out','return') NOT NULL,
  `direction` enum('in','out') NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_movements`
--

INSERT INTO `stock_movements` (`id`, `ingredient_id`, `type`, `direction`, `quantity`, `reference_id`, `note`, `created_by`, `created_at`) VALUES
(1, 13, 'purchase', 'in', 10.00, NULL, 'Bought from local supplier', 7, '2026-04-27 19:37:00'),
(2, 14, 'purchase', 'in', 20.00, NULL, 'Weekly stock refill', 7, '2026-04-27 19:37:22'),
(3, 16, 'purchase', 'in', 15.00, NULL, 'Daily fresh milk delivery', 7, '2026-04-27 19:37:42'),
(4, 16, 'waste', 'out', 3.00, NULL, 'Expired milk', 7, '2026-04-27 19:38:05'),
(5, 14, 'waste', 'out', 5.00, NULL, 'Rotten potatoes', 7, '2026-04-27 19:38:35'),
(6, 13, 'adjustment_in', 'in', 2.00, NULL, 'Stock recount correction', 7, '2026-04-27 19:39:00'),
(7, 15, 'adjustment_out', 'out', 1.00, NULL, 'Damaged during storage', 7, '2026-04-27 19:39:19'),
(8, 19, 'return', 'in', 2.00, NULL, 'Returned defective product', 7, '2026-04-27 19:39:38'),
(9, 20, 'sale', 'out', 0.18, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(10, 17, 'sale', 'out', 1.00, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(11, 18, 'sale', 'out', 1.00, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(12, 22, 'sale', 'out', 0.02, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(13, 23, 'sale', 'out', 0.02, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(14, 15, 'sale', 'out', 0.02, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(15, 16, 'sale', 'out', 0.20, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(16, 21, 'sale', 'out', 0.02, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(17, 31, 'sale', 'out', 0.05, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(18, 13, 'sale', 'out', 0.15, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(19, 17, 'sale', 'out', 1.00, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(20, 18, 'sale', 'out', 1.00, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(21, 22, 'sale', 'out', 0.02, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(22, 23, 'sale', 'out', 0.02, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(23, 14, 'sale', 'out', 0.20, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(24, 19, 'sale', 'out', 0.03, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(25, 24, 'sale', 'out', 0.05, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(26, 25, 'sale', 'out', 0.05, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(27, 21, 'sale', 'out', 0.03, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(28, 31, 'sale', 'out', 0.05, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(29, 16, 'sale', 'out', 0.25, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(30, 21, 'sale', 'out', 0.05, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(31, 30, 'sale', 'out', 0.10, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(32, 26, 'sale', 'out', 0.10, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(33, 21, 'sale', 'out', 0.08, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(34, 27, 'sale', 'out', 2.00, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(35, 28, 'sale', 'out', 0.02, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(36, 29, 'sale', 'out', 0.05, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(37, 15, 'sale', 'out', 0.02, 11, 'Auto deducted from order ORD-20260428050420', 7, '2026-04-28 05:04:20'),
(38, 15, 'sale', 'out', 0.04, 53, 'Auto deducted from order ORD-20260428074757', 7, '2026-04-28 07:47:57'),
(39, 16, 'sale', 'out', 0.30, 53, 'Auto deducted from order ORD-20260428074757', 7, '2026-04-28 07:47:57'),
(40, 16, 'sale', 'out', 0.40, 53, 'Auto deducted from order ORD-20260428074757', 7, '2026-04-28 07:47:57'),
(41, 15, 'sale', 'out', 0.04, 53, 'Auto deducted from order ORD-20260428074757', 7, '2026-04-28 07:47:57'),
(42, 15, 'sale', 'out', 0.02, 53, 'Auto deducted from order ORD-20260428074757', 7, '2026-04-28 07:47:57'),
(43, 15, 'sale', 'out', 0.02, 54, 'Auto deducted from order ORD-20260428083933', 7, '2026-04-28 08:39:33'),
(44, 16, 'sale', 'out', 0.15, 54, 'Auto deducted from order ORD-20260428083933', 7, '2026-04-28 08:39:33'),
(45, 16, 'sale', 'out', 0.20, 54, 'Auto deducted from order ORD-20260428083933', 7, '2026-04-28 08:39:33'),
(46, 15, 'sale', 'out', 0.02, 54, 'Auto deducted from order ORD-20260428083933', 7, '2026-04-28 08:39:33'),
(47, 15, 'sale', 'out', 0.04, 55, 'Auto deducted from order ORD-20260428090758', 7, '2026-04-28 09:07:58'),
(48, 16, 'sale', 'out', 0.20, 55, 'Auto deducted from order ORD-20260428090758', 7, '2026-04-28 09:07:58'),
(49, 15, 'sale', 'out', 0.02, 55, 'Auto deducted from order ORD-20260428090758', 7, '2026-04-28 09:07:58'),
(50, 16, 'sale', 'out', 0.25, 55, 'Auto deducted from order ORD-20260428090758', 7, '2026-04-28 09:07:58'),
(51, 21, 'sale', 'out', 0.05, 55, 'Auto deducted from order ORD-20260428090758', 7, '2026-04-28 09:07:58'),
(52, 30, 'sale', 'out', 0.10, 55, 'Auto deducted from order ORD-20260428090758', 7, '2026-04-28 09:07:58'),
(53, 15, 'sale', 'out', 0.02, 56, 'Auto deducted from order ORD-20260428133710', 9, '2026-04-28 13:37:10'),
(54, 16, 'sale', 'out', 0.15, 56, 'Auto deducted from order ORD-20260428133710', 9, '2026-04-28 13:37:10'),
(55, 15, 'sale', 'out', 0.02, 56, 'Auto deducted from order ORD-20260428133710', 9, '2026-04-28 13:37:10'),
(56, 25, 'sale', 'out', 0.20, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(57, 21, 'sale', 'out', 0.12, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(58, 31, 'sale', 'out', 0.20, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(59, 14, 'sale', 'out', 0.80, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(60, 19, 'sale', 'out', 0.12, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(61, 24, 'sale', 'out', 0.20, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(62, 20, 'sale', 'out', 0.54, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(63, 17, 'sale', 'out', 3.00, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(64, 18, 'sale', 'out', 3.00, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(65, 22, 'sale', 'out', 0.06, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(66, 23, 'sale', 'out', 0.06, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(67, 13, 'sale', 'out', 0.45, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(68, 17, 'sale', 'out', 3.00, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(69, 18, 'sale', 'out', 3.00, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(70, 22, 'sale', 'out', 0.06, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(71, 23, 'sale', 'out', 0.06, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(72, 15, 'sale', 'out', 0.04, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(73, 16, 'sale', 'out', 0.40, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(74, 21, 'sale', 'out', 0.04, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(75, 31, 'sale', 'out', 0.10, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(76, 13, 'sale', 'out', 0.45, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(77, 26, 'sale', 'out', 0.15, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(78, 19, 'sale', 'out', 0.12, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(79, 23, 'sale', 'out', 0.06, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(80, 26, 'sale', 'out', 0.10, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(81, 21, 'sale', 'out', 0.08, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(82, 27, 'sale', 'out', 2.00, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(83, 28, 'sale', 'out', 0.02, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(84, 29, 'sale', 'out', 0.05, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(85, 16, 'sale', 'out', 0.25, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(86, 21, 'sale', 'out', 0.05, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(87, 30, 'sale', 'out', 0.10, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(88, 15, 'sale', 'out', 0.02, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(89, 15, 'sale', 'out', 0.02, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(90, 16, 'sale', 'out', 0.20, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(91, 15, 'sale', 'out', 0.02, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(92, 15, 'sale', 'out', 0.02, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(93, 16, 'sale', 'out', 0.15, 57, 'Auto deducted from order ORD-20260428180307', 1, '2026-04-28 18:03:07'),
(94, 15, 'sale', 'out', 0.02, 58, 'Auto deducted from order ORD-20260429050143', 1, '2026-04-29 05:01:43'),
(95, 26, 'sale', 'out', 0.10, 58, 'Auto deducted from order ORD-20260429050143', 1, '2026-04-29 05:01:43'),
(96, 21, 'sale', 'out', 0.08, 58, 'Auto deducted from order ORD-20260429050143', 1, '2026-04-29 05:01:43'),
(97, 27, 'sale', 'out', 2.00, 58, 'Auto deducted from order ORD-20260429050143', 1, '2026-04-29 05:01:43'),
(98, 28, 'sale', 'out', 0.02, 58, 'Auto deducted from order ORD-20260429050143', 1, '2026-04-29 05:01:43'),
(99, 29, 'sale', 'out', 0.05, 58, 'Auto deducted from order ORD-20260429050143', 1, '2026-04-29 05:01:43'),
(100, 15, 'sale', 'out', 0.02, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(101, 16, 'sale', 'out', 0.20, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(102, 21, 'sale', 'out', 0.02, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(103, 31, 'sale', 'out', 0.05, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(104, 20, 'sale', 'out', 0.18, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(105, 17, 'sale', 'out', 1.00, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(106, 18, 'sale', 'out', 1.00, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(107, 22, 'sale', 'out', 0.02, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(108, 23, 'sale', 'out', 0.02, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(109, 13, 'sale', 'out', 0.15, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(110, 26, 'sale', 'out', 0.05, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(111, 19, 'sale', 'out', 0.04, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(112, 23, 'sale', 'out', 0.02, 59, 'Auto deducted from order ORD-20260429054424', 1, '2026-04-29 05:44:24'),
(113, 15, 'sale', 'out', 0.02, 60, 'Auto deducted from order ORD-20260429081114', 1, '2026-04-29 08:11:14'),
(114, 15, 'sale', 'out', 0.02, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(115, 26, 'sale', 'out', 0.10, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(116, 21, 'sale', 'out', 0.08, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(117, 27, 'sale', 'out', 2.00, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(118, 28, 'sale', 'out', 0.02, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(119, 29, 'sale', 'out', 0.05, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(120, 14, 'sale', 'out', 0.20, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(121, 19, 'sale', 'out', 0.03, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(122, 24, 'sale', 'out', 0.05, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(123, 13, 'sale', 'out', 0.15, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(124, 17, 'sale', 'out', 1.00, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(125, 18, 'sale', 'out', 1.00, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(126, 22, 'sale', 'out', 0.02, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(127, 23, 'sale', 'out', 0.02, 64, 'Auto deducted from order ORD-20260429195433', 1, '2026-04-29 19:54:33'),
(128, 15, 'sale', 'out', 0.02, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(129, 16, 'sale', 'out', 0.25, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(130, 21, 'sale', 'out', 0.05, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(131, 30, 'sale', 'out', 0.10, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(132, 14, 'sale', 'out', 0.20, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(133, 19, 'sale', 'out', 0.03, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(134, 24, 'sale', 'out', 0.05, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(135, 13, 'sale', 'out', 0.15, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(136, 26, 'sale', 'out', 0.05, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(137, 19, 'sale', 'out', 0.04, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(138, 23, 'sale', 'out', 0.02, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(139, 20, 'sale', 'out', 0.18, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(140, 17, 'sale', 'out', 1.00, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(141, 18, 'sale', 'out', 1.00, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(142, 22, 'sale', 'out', 0.02, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(143, 23, 'sale', 'out', 0.02, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(144, 13, 'sale', 'out', 0.15, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(145, 17, 'sale', 'out', 1.00, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(146, 18, 'sale', 'out', 1.00, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(147, 22, 'sale', 'out', 0.02, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(148, 23, 'sale', 'out', 0.02, 65, 'Auto deducted from order ORD-20260429201240', 1, '2026-04-29 20:12:40'),
(149, 15, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(150, 16, 'sale', 'out', 0.20, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(151, 15, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(152, 14, 'sale', 'out', 0.20, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(153, 19, 'sale', 'out', 0.03, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(154, 24, 'sale', 'out', 0.05, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(155, 25, 'sale', 'out', 0.05, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(156, 21, 'sale', 'out', 0.03, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(157, 31, 'sale', 'out', 0.05, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(158, 13, 'sale', 'out', 0.15, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(159, 26, 'sale', 'out', 0.05, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(160, 19, 'sale', 'out', 0.04, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(161, 23, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(162, 15, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(163, 15, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(164, 16, 'sale', 'out', 0.20, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(165, 21, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(166, 31, 'sale', 'out', 0.05, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(167, 20, 'sale', 'out', 0.18, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(168, 17, 'sale', 'out', 1.00, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(169, 18, 'sale', 'out', 1.00, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(170, 22, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(171, 23, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(172, 13, 'sale', 'out', 0.15, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(173, 17, 'sale', 'out', 1.00, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(174, 18, 'sale', 'out', 1.00, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(175, 22, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(176, 23, 'sale', 'out', 0.02, 66, 'Auto deducted from order ORD-20260430092630', 1, '2026-04-30 09:26:30'),
(177, 26, 'sale', 'out', 0.10, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(178, 21, 'sale', 'out', 0.08, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(179, 27, 'sale', 'out', 2.00, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(180, 28, 'sale', 'out', 0.02, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(181, 29, 'sale', 'out', 0.05, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(182, 14, 'sale', 'out', 0.20, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(183, 19, 'sale', 'out', 0.03, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(184, 24, 'sale', 'out', 0.05, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(185, 13, 'sale', 'out', 0.15, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(186, 26, 'sale', 'out', 0.05, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(187, 19, 'sale', 'out', 0.04, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(188, 23, 'sale', 'out', 0.02, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(189, 15, 'sale', 'out', 0.02, 67, 'Auto deducted from order ORD-20260430092859', 10, '2026-04-30 09:28:59'),
(190, 15, 'sale', 'out', 0.02, 68, 'Auto deducted from order ORD-20260504084830', 1, '2026-05-04 08:48:30'),
(191, 16, 'sale', 'out', 0.15, 68, 'Auto deducted from order ORD-20260504084830', 1, '2026-05-04 08:48:30'),
(192, 16, 'sale', 'out', 0.20, 68, 'Auto deducted from order ORD-20260504084830', 1, '2026-05-04 08:48:30'),
(193, 15, 'sale', 'out', 0.02, 68, 'Auto deducted from order ORD-20260504084830', 1, '2026-05-04 08:48:30'),
(194, 15, 'sale', 'out', 0.02, 68, 'Auto deducted from order ORD-20260504084830', 1, '2026-05-04 08:48:30'),
(195, 15, 'sale', 'out', 0.02, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(196, 13, 'sale', 'out', 0.15, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(197, 26, 'sale', 'out', 0.05, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(198, 19, 'sale', 'out', 0.04, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(199, 23, 'sale', 'out', 0.02, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(200, 14, 'sale', 'out', 0.20, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(201, 19, 'sale', 'out', 0.03, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(202, 24, 'sale', 'out', 0.05, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(203, 13, 'sale', 'out', 0.30, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(204, 17, 'sale', 'out', 2.00, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(205, 18, 'sale', 'out', 2.00, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(206, 22, 'sale', 'out', 0.04, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(207, 23, 'sale', 'out', 0.04, 69, 'Auto deducted from order ORD-20260504085624', 1, '2026-05-04 08:56:24'),
(208, 15, 'sale', 'out', 0.02, 70, 'Auto deducted from order ORD-20260504111359', 1, '2026-05-04 11:13:59'),
(209, 26, 'sale', 'out', 0.10, 70, 'Auto deducted from order ORD-20260504111359', 1, '2026-05-04 11:13:59'),
(210, 21, 'sale', 'out', 0.08, 70, 'Auto deducted from order ORD-20260504111359', 1, '2026-05-04 11:13:59'),
(211, 27, 'sale', 'out', 2.00, 70, 'Auto deducted from order ORD-20260504111359', 1, '2026-05-04 11:13:59'),
(212, 28, 'sale', 'out', 0.02, 70, 'Auto deducted from order ORD-20260504111359', 1, '2026-05-04 11:13:59'),
(213, 29, 'sale', 'out', 0.05, 70, 'Auto deducted from order ORD-20260504111359', 1, '2026-05-04 11:13:59'),
(214, 15, 'sale', 'out', 0.02, 71, 'Auto deducted from order ORD-20260505090422', 1, '2026-05-05 09:04:22'),
(215, 26, 'sale', 'out', 0.10, 71, 'Auto deducted from order ORD-20260505090422', 1, '2026-05-05 09:04:22'),
(216, 21, 'sale', 'out', 0.08, 71, 'Auto deducted from order ORD-20260505090422', 1, '2026-05-05 09:04:22'),
(217, 27, 'sale', 'out', 2.00, 71, 'Auto deducted from order ORD-20260505090422', 1, '2026-05-05 09:04:22'),
(218, 28, 'sale', 'out', 0.02, 71, 'Auto deducted from order ORD-20260505090422', 1, '2026-05-05 09:04:22'),
(219, 29, 'sale', 'out', 0.05, 71, 'Auto deducted from order ORD-20260505090422', 1, '2026-05-05 09:04:22'),
(220, 16, 'sale', 'out', 0.20, 74, 'Auto deducted from order ORD-20260602092114', 11, '2026-06-02 09:21:14'),
(221, 15, 'sale', 'out', 0.02, 74, 'Auto deducted from order ORD-20260602092114', 11, '2026-06-02 09:21:14'),
(222, 26, 'sale', 'out', 0.10, 74, 'Auto deducted from order ORD-20260602092114', 11, '2026-06-02 09:21:14'),
(223, 21, 'sale', 'out', 0.08, 74, 'Auto deducted from order ORD-20260602092114', 11, '2026-06-02 09:21:14'),
(224, 27, 'sale', 'out', 2.00, 74, 'Auto deducted from order ORD-20260602092114', 11, '2026-06-02 09:21:14'),
(225, 28, 'sale', 'out', 0.02, 74, 'Auto deducted from order ORD-20260602092114', 11, '2026-06-02 09:21:14'),
(226, 29, 'sale', 'out', 0.05, 74, 'Auto deducted from order ORD-20260602092114', 11, '2026-06-02 09:21:14'),
(227, 15, 'sale', 'out', 0.02, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(228, 16, 'sale', 'out', 0.20, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(229, 21, 'sale', 'out', 0.02, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(230, 31, 'sale', 'out', 0.05, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(231, 14, 'sale', 'out', 0.20, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(232, 19, 'sale', 'out', 0.03, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(233, 24, 'sale', 'out', 0.05, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(234, 20, 'sale', 'out', 0.18, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(235, 17, 'sale', 'out', 1.00, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(236, 18, 'sale', 'out', 1.00, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(237, 22, 'sale', 'out', 0.02, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(238, 23, 'sale', 'out', 0.02, 75, 'Auto deducted from order ORD-20260602092149', 11, '2026-06-02 09:21:49'),
(239, 15, 'sale', 'out', 0.02, 76, 'Auto deducted from order ORD-20260602092252', 11, '2026-06-02 09:22:52'),
(240, 26, 'sale', 'out', 0.10, 76, 'Auto deducted from order ORD-20260602092252', 11, '2026-06-02 09:22:52'),
(241, 21, 'sale', 'out', 0.08, 76, 'Auto deducted from order ORD-20260602092252', 11, '2026-06-02 09:22:52'),
(242, 27, 'sale', 'out', 2.00, 76, 'Auto deducted from order ORD-20260602092252', 11, '2026-06-02 09:22:52'),
(243, 28, 'sale', 'out', 0.02, 76, 'Auto deducted from order ORD-20260602092252', 11, '2026-06-02 09:22:52'),
(244, 29, 'sale', 'out', 0.05, 76, 'Auto deducted from order ORD-20260602092252', 11, '2026-06-02 09:22:52'),
(245, 15, 'sale', 'out', 0.02, 77, 'Auto deducted from order ORD-20260603090531', 11, '2026-06-03 09:05:31'),
(246, 13, 'sale', 'out', 0.15, 77, 'Auto deducted from order ORD-20260603090531', 11, '2026-06-03 09:05:31'),
(247, 17, 'sale', 'out', 1.00, 77, 'Auto deducted from order ORD-20260603090531', 11, '2026-06-03 09:05:31'),
(248, 18, 'sale', 'out', 1.00, 77, 'Auto deducted from order ORD-20260603090531', 11, '2026-06-03 09:05:31'),
(249, 22, 'sale', 'out', 0.02, 77, 'Auto deducted from order ORD-20260603090531', 11, '2026-06-03 09:05:31'),
(250, 23, 'sale', 'out', 0.02, 77, 'Auto deducted from order ORD-20260603090531', 11, '2026-06-03 09:05:31'),
(251, 26, 'sale', 'out', 0.30, 97, 'Auto deducted from order ORD-20260609121448', 11, '2026-06-09 12:14:48'),
(252, 21, 'sale', 'out', 0.24, 97, 'Auto deducted from order ORD-20260609121448', 11, '2026-06-09 12:14:48'),
(253, 27, 'sale', 'out', 6.00, 97, 'Auto deducted from order ORD-20260609121448', 11, '2026-06-09 12:14:48'),
(254, 28, 'sale', 'out', 0.06, 97, 'Auto deducted from order ORD-20260609121448', 11, '2026-06-09 12:14:48'),
(255, 29, 'sale', 'out', 0.15, 97, 'Auto deducted from order ORD-20260609121448', 11, '2026-06-09 12:14:48'),
(256, 16, 'sale', 'out', 0.25, 97, 'Auto deducted from order ORD-20260609121448', 11, '2026-06-09 12:14:48'),
(257, 21, 'sale', 'out', 0.05, 97, 'Auto deducted from order ORD-20260609121448', 11, '2026-06-09 12:14:48'),
(258, 30, 'sale', 'out', 0.10, 97, 'Auto deducted from order ORD-20260609121448', 11, '2026-06-09 12:14:48'),
(259, 13, 'sale', 'out', 0.15, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(260, 17, 'sale', 'out', 0.05, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(261, 22, 'sale', 'out', 0.15, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(262, 37, 'sale', 'out', 0.02, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(263, 18, 'sale', 'out', 2.00, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(264, 45, 'sale', 'out', 0.01, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(265, 29, 'sale', 'out', 0.05, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(266, 15, 'sale', 'out', 0.06, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(267, 16, 'sale', 'out', 0.10, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(268, 16, 'sale', 'out', 0.02, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(269, 21, 'sale', 'out', 0.15, 106, 'Auto deducted from order ORD-20260615215923', 11, '2026-06-15 21:59:23'),
(270, 49, 'sale', 'out', 0.12, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(271, 29, 'sale', 'out', 0.03, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(272, 51, 'sale', 'out', 0.15, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(273, 52, 'sale', 'out', 0.03, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(274, 53, 'sale', 'out', 0.05, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(275, 24, 'sale', 'out', 0.02, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(276, 50, 'sale', 'out', 0.01, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(277, 54, 'sale', 'out', 0.02, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(278, 13, 'sale', 'out', 0.15, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(279, 17, 'sale', 'out', 0.05, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(280, 22, 'sale', 'out', 0.15, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(281, 37, 'sale', 'out', 0.02, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(282, 18, 'sale', 'out', 2.00, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(283, 45, 'sale', 'out', 0.01, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(284, 29, 'sale', 'out', 0.05, 107, 'Auto deducted from order ORD-20260617165557', 11, '2026-06-17 16:55:57'),
(285, 20, 'sale', 'out', 0.18, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(286, 17, 'sale', 'out', 1.00, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(287, 18, 'sale', 'out', 1.00, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(288, 22, 'sale', 'out', 0.02, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(289, 23, 'sale', 'out', 0.02, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(290, 14, 'sale', 'out', 0.20, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(291, 19, 'sale', 'out', 0.03, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(292, 24, 'sale', 'out', 0.05, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(293, 25, 'sale', 'out', 0.05, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(294, 21, 'sale', 'out', 0.03, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(295, 31, 'sale', 'out', 0.05, 108, 'Auto deducted from order ORD-20260617165603', 11, '2026-06-17 16:56:03'),
(296, 13, 'sale', 'out', 0.15, 109, 'Auto deducted from order ORD-20260617165616', 11, '2026-06-17 16:56:16'),
(297, 26, 'sale', 'out', 0.05, 109, 'Auto deducted from order ORD-20260617165616', 11, '2026-06-17 16:56:16'),
(298, 19, 'sale', 'out', 0.04, 109, 'Auto deducted from order ORD-20260617165616', 11, '2026-06-17 16:56:16'),
(299, 23, 'sale', 'out', 0.02, 109, 'Auto deducted from order ORD-20260617165616', 11, '2026-06-17 16:56:16'),
(300, 16, 'sale', 'out', 0.20, 109, 'Auto deducted from order ORD-20260617165616', 11, '2026-06-17 16:56:16'),
(301, 15, 'sale', 'out', 0.02, 109, 'Auto deducted from order ORD-20260617165616', 11, '2026-06-17 16:56:16'),
(302, 13, 'sale', 'out', 0.15, 110, 'Auto deducted from order ORD-20260618064334', 11, '2026-06-18 06:43:34'),
(303, 17, 'sale', 'out', 0.05, 110, 'Auto deducted from order ORD-20260618064334', 11, '2026-06-18 06:43:34'),
(304, 22, 'sale', 'out', 0.15, 110, 'Auto deducted from order ORD-20260618064334', 11, '2026-06-18 06:43:34'),
(305, 37, 'sale', 'out', 0.02, 110, 'Auto deducted from order ORD-20260618064334', 11, '2026-06-18 06:43:34'),
(306, 18, 'sale', 'out', 2.00, 110, 'Auto deducted from order ORD-20260618064334', 11, '2026-06-18 06:43:34'),
(307, 45, 'sale', 'out', 0.01, 110, 'Auto deducted from order ORD-20260618064334', 11, '2026-06-18 06:43:34'),
(308, 29, 'sale', 'out', 0.05, 110, 'Auto deducted from order ORD-20260618064334', 11, '2026-06-18 06:43:34'),
(309, 15, 'sale', 'out', 0.02, 110, 'Auto deducted from order ORD-20260618064334', 11, '2026-06-18 06:43:34'),
(310, 20, 'sale', 'out', 0.18, 111, 'Auto deducted from order ORD-20260618064339', 11, '2026-06-18 06:43:39'),
(311, 17, 'sale', 'out', 1.00, 111, 'Auto deducted from order ORD-20260618064339', 11, '2026-06-18 06:43:39'),
(312, 18, 'sale', 'out', 1.00, 111, 'Auto deducted from order ORD-20260618064339', 11, '2026-06-18 06:43:39'),
(313, 22, 'sale', 'out', 0.02, 111, 'Auto deducted from order ORD-20260618064339', 11, '2026-06-18 06:43:39'),
(314, 23, 'sale', 'out', 0.02, 111, 'Auto deducted from order ORD-20260618064339', 11, '2026-06-18 06:43:39'),
(315, 25, 'sale', 'out', 0.05, 111, 'Auto deducted from order ORD-20260618064339', 11, '2026-06-18 06:43:39'),
(316, 21, 'sale', 'out', 0.03, 111, 'Auto deducted from order ORD-20260618064339', 11, '2026-06-18 06:43:39'),
(317, 31, 'sale', 'out', 0.05, 111, 'Auto deducted from order ORD-20260618064339', 11, '2026-06-18 06:43:39'),
(318, 13, 'sale', 'out', 0.15, 112, 'Auto deducted from order ORD-20260618064345', 11, '2026-06-18 06:43:45'),
(319, 26, 'sale', 'out', 0.05, 112, 'Auto deducted from order ORD-20260618064345', 11, '2026-06-18 06:43:45'),
(320, 19, 'sale', 'out', 0.04, 112, 'Auto deducted from order ORD-20260618064345', 11, '2026-06-18 06:43:45'),
(321, 23, 'sale', 'out', 0.02, 112, 'Auto deducted from order ORD-20260618064345', 11, '2026-06-18 06:43:45'),
(322, 15, 'sale', 'out', 0.06, 113, 'Auto deducted from order ORD-20260624062603', 11, '2026-06-24 06:26:03'),
(323, 16, 'sale', 'out', 0.10, 113, 'Auto deducted from order ORD-20260624062603', 11, '2026-06-24 06:26:03'),
(324, 16, 'sale', 'out', 0.02, 113, 'Auto deducted from order ORD-20260624062603', 11, '2026-06-24 06:26:03'),
(325, 21, 'sale', 'out', 0.15, 113, 'Auto deducted from order ORD-20260624062603', 11, '2026-06-24 06:26:03'),
(326, 15, 'sale', 'out', 0.02, 113, 'Auto deducted from order ORD-20260624062603', 11, '2026-06-24 06:26:03'),
(327, 16, 'sale', 'out', 0.15, 113, 'Auto deducted from order ORD-20260624062603', 11, '2026-06-24 06:26:03'),
(328, 15, 'sale', 'out', 0.02, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(329, 16, 'sale', 'out', 0.20, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(330, 21, 'sale', 'out', 0.02, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(331, 31, 'sale', 'out', 0.05, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(332, 25, 'sale', 'out', 0.05, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(333, 21, 'sale', 'out', 0.03, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(334, 31, 'sale', 'out', 0.05, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(335, 14, 'sale', 'out', 0.20, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(336, 19, 'sale', 'out', 0.03, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(337, 24, 'sale', 'out', 0.05, 114, 'Auto deducted from order ORD-20260624062612', 11, '2026-06-24 06:26:12'),
(338, 20, 'sale', 'out', 0.18, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(339, 17, 'sale', 'out', 1.00, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(340, 18, 'sale', 'out', 1.00, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(341, 22, 'sale', 'out', 0.02, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(342, 23, 'sale', 'out', 0.02, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(343, 25, 'sale', 'out', 0.05, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(344, 21, 'sale', 'out', 0.03, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(345, 31, 'sale', 'out', 0.05, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(346, 26, 'sale', 'out', 0.10, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(347, 21, 'sale', 'out', 0.08, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(348, 27, 'sale', 'out', 2.00, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(349, 28, 'sale', 'out', 0.02, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(350, 29, 'sale', 'out', 0.05, 115, 'Auto deducted from order ORD-20260624062623', 11, '2026-06-24 06:26:23'),
(351, 15, 'sale', 'out', 0.02, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(352, 16, 'sale', 'out', 0.20, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(353, 21, 'sale', 'out', 0.02, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(354, 31, 'sale', 'out', 0.05, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(355, 25, 'sale', 'out', 0.05, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(356, 21, 'sale', 'out', 0.03, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(357, 31, 'sale', 'out', 0.05, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(358, 14, 'sale', 'out', 0.20, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(359, 19, 'sale', 'out', 0.03, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(360, 24, 'sale', 'out', 0.05, 116, 'Auto deducted from order ORD-20260625103633', 11, '2026-06-25 10:36:33'),
(361, 15, 'sale', 'out', 0.02, 117, 'Auto deducted from accepted online order ORD-1072', 11, '2026-06-28 01:47:19'),
(362, 16, 'sale', 'out', 0.15, 117, 'Auto deducted from accepted online order ORD-1072', 11, '2026-06-28 01:47:19'),
(363, 15, 'sale', 'out', 0.02, 117, 'Auto deducted from accepted online order ORD-1072', 11, '2026-06-28 01:47:19');

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `short_name` varchar(20) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `short_name`, `created_at`) VALUES
(1, 'Piece', 'pc', '2026-04-27 09:59:07'),
(2, 'Kilogram', 'kg', '2026-04-27 09:59:07'),
(3, 'Gram', 'g', '2026-04-27 09:59:07'),
(4, 'Liter', 'L', '2026-04-27 09:59:07'),
(5, 'Milliliter', 'ml', '2026-04-27 09:59:07');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@kofico.com', '01700000000', '$2y$10$QxnKCPk6GfrWuoIeMaP52ekX5EPcqfkCkGEfAc90JIoK3EacIBoyS', 'active', '2026-04-27 09:39:07', '2026-07-01 08:34:36'),
(8, 'Fatema yeasmin Momo', 'nilimamomo123@gmail.com', '01941724660', '$2y$10$cvcCXgiDaeBLc3idfJLFBeS.AAKHQDNxG9tFOiBk75ne0leD5s2/q', 'active', '2026-04-28 01:13:23', '2026-04-28 09:01:35'),
(9, 'ashik', 'codekman@gmail.com', '01675645158', '$2y$10$x2.2L4pWel8.ERxN7wgSFObSIczAvQmPxN4vXR5OKXDWqi1trUTMe', 'active', '2026-04-28 03:12:34', '2026-04-28 03:12:34'),
(10, 'arafat jahan anika', 'anika123@gmail.com', '01939459409', '$2y$10$tiRP9UvUNkoflUKkeJwCQuc7xP0laknkpwVDJJYTBUyJemTCDfUAK', 'active', '2026-04-28 09:00:16', '2026-04-28 09:00:16'),
(11, 'owner', 'owner@positivepos.com', '1234567890', '$2y$10$8NJAcIUZhFMNM978z12TTuXx5vxOXY3A/dJ3Um/VtB3yBoMkm1Nv2', 'active', '2026-05-20 04:42:43', '2026-05-20 04:42:43'),
(12, 'salesman', 'salesman@positivepos.com', '1234567890', '$2y$10$MMmPW6QPmNtSz.AHHZXaE.MYEJAiJfbgmW96aERYu/bwibd.6YTs2', 'active', '2026-05-20 04:43:18', '2026-05-20 04:43:18');

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`id`, `user_id`, `role_id`) VALUES
(1, 1, 1),
(8, 8, 2),
(9, 9, 3),
(10, 10, 3),
(11, 11, 1),
(12, 12, 3);

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `contact_person` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`id`, `name`, `contact_person`, `phone`, `email`, `address`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Fresh Farm Supplies', 'Abdul Rahman', '01710000001', 'freshfarm@gmail.com', 'Dhaka, Bangladesh', 1, '2026-04-28 20:05:28', NULL),
(2, 'Coffee Bean Traders', 'Sakib Hasan', '01710000002', 'coffeebean@gmail.com', 'Chattogram, Bangladesh', 1, '2026-04-28 20:05:28', NULL),
(3, 'Dairy Best Ltd.', 'Nusrat Jahan', '01710000003', 'dairybest@gmail.com', 'Gazipur, Bangladesh', 1, '2026-04-28 20:05:28', NULL),
(4, 'Frozen Foods BD', 'Imran Hossain', '01710000004', 'frozenfoods@gmail.com', 'Khulna, Bangladesh', 1, '2026-04-28 20:05:28', NULL),
(5, 'Spice World', 'Tanvir Ahmed', '01710000005', 'spiceworld@gmail.com', 'Sylhet, Bangladesh', 1, '2026-04-28 20:05:28', NULL),
(6, 'Beverage Hub', 'Mehedi Hasan', '01710000006', 'beveragehub@gmail.com', 'Dhaka, Bangladesh', 1, '2026-04-28 20:05:28', NULL),
(7, 'Bakery Raw Materials', 'Farhana Akter', '01710000007', 'bakeryraw@gmail.com', 'Rajshahi, Bangladesh', 1, '2026-04-28 20:05:28', NULL),
(8, 'Packaging Solutions', 'Rifat Karim', '01710000008', 'packaging@gmail.com', 'Narayanganj, Bangladesh', 1, '2026-04-28 20:05:28', NULL),
(9, 'Ice Cream Supply Co.', 'Jannat Mim', '01710000009', 'icecream@gmail.com', 'Barishal, Bangladesh', 1, '2026-04-28 20:05:28', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ai_chat_logs`
--
ALTER TABLE `ai_chat_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `unit_id` (`unit_id`);

--
-- Indexes for table `menu_categories`
--
ALTER TABLE `menu_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `is_read` (`is_read`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_no` (`order_no`),
  ADD KEY `fk_orders_customer` (`customer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `order_status_logs`
--
ALTER TABLE `order_status_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `payment_method_id` (`payment_method_id`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `recipe_items`
--
ALTER TABLE `recipe_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_item_id` (`menu_item_id`),
  ADD KEY `ingredient_id` (`ingredient_id`),
  ADD KEY `unit_id` (`unit_id`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `menu_item_id` (`menu_item_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_role_permission` (`role_id`,`permission_id`),
  ADD KEY `permission_id` (`permission_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ingredient_id` (`ingredient_id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_role` (`user_id`,`role_id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ai_chat_logs`
--
ALTER TABLE `ai_chat_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `menu_categories`
--
ALTER TABLE `menu_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=277;

--
-- AUTO_INCREMENT for table `order_status_history`
--
ALTER TABLE `order_status_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `order_status_logs`
--
ALTER TABLE `order_status_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `recipe_items`
--
ALTER TABLE `recipe_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=364;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  ADD CONSTRAINT `customer_addresses_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD CONSTRAINT `ingredients_ibfk_1` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD CONSTRAINT `order_status_history_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`);

--
-- Constraints for table `recipe_items`
--
ALTER TABLE `recipe_items`
  ADD CONSTRAINT `recipe_items_ibfk_1` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `recipe_items_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `recipe_items_ibfk_3` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`);

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD CONSTRAINT `stock_movements_ibfk_1` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
