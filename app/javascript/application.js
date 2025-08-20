document.addEventListener('DOMContentLoaded', function() {
  const showMoreButton = document.getElementById('show-more-tags');
  const hiddenTagsDiv = document.getElementById('hidden-tags');

  if (showMoreButton && hiddenTagsDiv) {
    showMoreButton.addEventListener('click', function() {
      hiddenTagsDiv.style.display = 'block';
      showMoreButton.style.display = 'none';
    });
  }
});
document.addEventListener('DOMContentLoaded', () => {
  const createTagBtn = document.getElementById('create-tag-btn');
  const newTagInput = document.getElementById('new-tag-input');
  const existingTagsList = document.getElementById('existing-tags-list');

  if (createTagBtn && newTagInput && existingTagsList) {
    createTagBtn.addEventListener('click', async () => {
      const tagName = newTagInput.value.trim();

      if (!tagName) {
        alert('タグ名を入力してください。');
        return;
      }

      try {
        const response = await fetch('/tags', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
            'X-CSRF-Token': document.querySelector('meta[name="csrf-token"]').content
          },
          body: JSON.stringify({ tag_name: tagName })
        });

        const data = await response.json();

        if (data.success) {
          // 成功した場合、新しいタグのHTMLをリストに追加
          existingTagsList.insertAdjacentHTML('beforeend', data.html);
          // 入力欄をクリア
          newTagInput.value = '';
        } else {
          alert('タグの作成に失敗しました: ' + data.errors.join(', '));
        }
      } catch (error) {
        console.error('Error:', error);
        alert('通信エラーが発生しました。');
      }
    });
  }
});

document.addEventListener('DOMContentLoaded', () => {
 const elementsToAnimate = document.querySelectorAll('.fade-in-left');

 elementsToAnimate.forEach((element, index) => {
 setTimeout(() => {
 element.style.animation = 'fadeInFromLeft 1s ease-out forwards';
 }, index * 300); // 少しずつ遅延させてアニメーションを開始（任意）
 });
});

document.addEventListener('DOMContentLoaded', () => {
 const elementsToAnimate = document.querySelectorAll('.fade-in-center-horizontal');

 elementsToAnimate.forEach((element, index) => {
 setTimeout(() => {
 element.style.animation = 'fadeInCenterHorizontal 0.8s ease-out forwards';
 }, index * 200); // 少しずつ遅延させてアニメーションを開始（任意）
 });
});

document.addEventListener('DOMContentLoaded', () => {
  const elementsToAnimate = document.querySelectorAll('.fade-in');

  elementsToAnimate.forEach((element, index) => {
    // 順番にアニメーションを開始するために少し遅延を設定
    setTimeout(() => {
      element.style.animation = 'fadeIn 1s forwards';
    }, index * 200); // 0.2秒ずつ遅延させる
  });
});

document.addEventListener('DOMContentLoaded', () => {
  const elementsToAnimate = document.querySelectorAll('.fade-in');

  elementsToAnimate.forEach((element, index) => {
    // 順番にアニメーションを開始するために少し遅延を設定
    setTimeout(() => {
      element.style.animation = 'fadeIn 1s forwards';
    }, index * 200); // 0.2秒ずつ遅延させる
  });
  
  // もっと見るボタンとタグコンテナのDOM要素を取得
  const showMoreButton = document.getElementById('show-more-tags');
  const hiddenTags = document.getElementById('hidden-tags');
  const showAllButton = document.getElementById('show-all-tags');

  if (showMoreButton && hiddenTags && showAllButton) {
    // 「もっと見る」ボタンをクリックしたときの処理
    showMoreButton.addEventListener('click', () => {
      hiddenTags.style.display = 'block'; // 隠れていたタグを表示
      showMoreButton.style.display = 'none'; // 「もっと見る」ボタンを非表示
      showAllButton.style.display = 'block'; // 「もとに戻す」ボタンを表示
    });

    // 「もとに戻す」ボタンをクリックしたときの処理
    showAllButton.addEventListener('click', () => {
      hiddenTags.style.display = 'none'; // タグを再び非表示
      showMoreButton.style.display = 'block'; // 「もっと見る」ボタンを再表示
      showAllButton.style.display = 'none'; // 「もとに戻す」ボタンを非表示
    });
  }
  
  // 各書籍のコンテナにクリックイベントを追加
  const bookContainers = document.querySelectorAll('.bookshelf-container');
  bookContainers.forEach(container => {
    container.addEventListener('click', () => {
      const detailLink = container.querySelector('a');
      if (detailLink) {
        window.location.href = detailLink.href; // 詳細ページへ遷移
      }
    });
  });
});
