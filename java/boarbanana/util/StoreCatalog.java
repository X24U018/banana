package boarbanana.util;

import java.util.ArrayList;
import java.util.List;

public class StoreCatalog {

    public static class GameItem {
        private final int id;
        private final String title;
        private final String genre;
        private final int price;
        private final int originalPrice;
        private final int downloads;
        private final String releaseDate;
        private final String description;
        private final String image;
        private final boolean featured;

        public GameItem(int id, String title, String genre, int price, int originalPrice, int downloads,
                String releaseDate, String description, String image, boolean featured) {
            this.id = id;
            this.title = title;
            this.genre = genre;
            this.price = price;
            this.originalPrice = originalPrice;
            this.downloads = downloads;
            this.releaseDate = releaseDate;
            this.description = description;
            this.image = image;
            this.featured = featured;
        }

        public int getId() {
            return id;
        }

        public String getTitle() {
            return title;
        }

        public String getGenre() {
            return genre;
        }

        public int getPrice() {
            return price;
        }

        public int getOriginalPrice() {
            return originalPrice;
        }

        public int getDownloads() {
            return downloads;
        }

        public String getReleaseDate() {
            return releaseDate;
        }

        public String getDescription() {
            return description;
        }

        public String getImage() {
            return image;
        }

        public boolean isFeatured() {
            return featured;
        }

        public int getDiscountRate() {
            if (originalPrice <= 0 || originalPrice <= price) {
                return 0;
            }
            return Math.round((1f - ((float) price / (float) originalPrice)) * 100f);
        }
    }

    public static List<GameItem> getGames() {
        List<GameItem> list = new ArrayList<>();
        list.add(new GameItem(1, "NEON FRONTIER", "アクション", 2980, 4980, 12500,
                "2026-09-20", "閉ざされた都市で残された希望を取り戻す超高速アクション冒険。"
                        + "仲間と協力しながら難敵を突破していく。", "", true));
        list.add(new GameItem(2, "FOREST STORY", "アドベンチャー", 1980, 1980, 8300,
                "2026-09-15", "生命の息づく森を舞台にしたアドベンチャー。メッセージと選択が物語を変える。",
                "", true));
        list.add(new GameItem(3, "CYBER RACER", "レース", 1500, 3000, 15200,
                "2026-08-25", "ネオンが灯る街を高速で駆け抜けるサーキットアドベンチャー。", "", false));
        list.add(new GameItem(4, "DUNGEON QUEST", "RPG", 3980, 3980, 9700,
                "2026-10-01", "ダンジョン探索と成長を重視した本格RPG。装備と仲間を育てながら冒険を進める。",
                "", true));
        list.add(new GameItem(5, "STAR DEFENDER", "シューティング", 980, 1980, 6100,
                "2026-10-05", "宇宙要塞防衛をテーマにしたエキサイティングなシューティングゲーム。", "", false));
        list.add(new GameItem(6, "CITY BUILDER", "シミュレーション", 2480, 2480, 11200,
                "2026-09-10", "未来都市の設計と経営を行うシミュレーション。資源管理と成長戦略が鍵となる。",
                "", false));
        return list;
    }

    public static GameItem findById(int gameId) {
        for (GameItem item : getGames()) {
            if (item.getId() == gameId) {
                return item;
            }
        }
        return null;
    }
}
