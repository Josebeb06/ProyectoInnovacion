import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { FeedService } from '../services/feed.service';
import { SafePipe } from '../pipes/safe.pipe';

@Component({
  selector: 'app-feed',
  standalone: true,
  imports: [CommonModule, FormsModule, SafePipe],
  templateUrl: './feed.html',
  styleUrls: ['./feed.scss']
})
export class FeedComponent implements OnInit {
  feedItems: any[] = [];
  commentTexts: { [key: number]: string } = {};
  showComments: { [key: number]: boolean } = {};

  constructor(private feedService: FeedService) {}

  ngOnInit() {
    this.loadFeed();
  }

  loadFeed() {
    this.feedService.getFeed().subscribe(items => {
      this.feedItems = items;
    });
  }

  toggleComments(feedId: number) {
    this.showComments[feedId] = !this.showComments[feedId];
  }

  addComment(feedId: number) {
    const texto = this.commentTexts[feedId];
    if (!texto?.trim()) return;

    const usuario = JSON.parse(localStorage.getItem('usuario')!);
    this.feedService.addComment(feedId, texto, usuario.id).subscribe(comment => {
      const feedItem = this.feedItems.find(f => f.id === feedId);
      if (feedItem) {
        feedItem.comments = feedItem.comments || [];
        feedItem.comments.push(comment);
      }
      this.commentTexts[feedId] = '';
    });
  }


  isVideo(url: string): boolean {
    return url.includes('youtube') || url.includes('youtu.be') || url.includes('tiktok') || url.includes('reel');
  }

  getEmbedUrl(url: string): string {
    // para YT / TikTok / Reels
    if (url.includes('youtube') || url.includes('youtu.be')) {
      const videoId = url.split('v=')[1] || url.split('/').pop();
      return `https://www.youtube.com/embed/${videoId}`;
    }
    if (url.includes('tiktok')) {
      return url.replace('www.tiktok.com', 'www.tiktok.com/embed'); 
    }
    if (url.includes('reel')) {
      return url.replace('www.instagram.com/reel', 'www.instagram.com/reel/embed');
    }
    return url;
  }
}
