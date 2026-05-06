<div class="blog-headline">
    <a href="{$post.url}">
        <h3>{$post.title|truncate:"{if isset($title_length)}{$title_length}{else}999{/if}":"{if isset($title_length)}...{else}{/if}"}</h3>
    </a>
</div>