{*
* 2017 IQIT-COMMERCE.COM
*
* NOTICE OF LICENSE
*
* This file is licenced under the Software License Agreement.
* With the purchase or the installation of the software in your application
* you accept the licence agreement
*
* @author    IQIT-COMMERCE.COM <support@iqit-commerce.com>
* @copyright 2017 IQIT-COMMERCE.COM
* @license   Commercial license (You can not resell or redistribute this software.)
*
*}

{extends file="helpers/form/form.tpl"}

{block name="label"}
    {if $input.type == 'link_blocks'}

    {else}
        {$smarty.block.parent}
    {/if}
{/block}

{block name="legend"}
    <h3>
        {if isset($field.image)}<img src="{$field.image}" alt="{$field.title|escape:'html':'UTF-8'}" />{/if}
        {if isset($field.icon)}<i class="{$field.icon}"></i>{/if}
        {$field.title}
        <span class="panel-heading-action">
            {foreach from=$toolbar_btn item=btn key=k}
                {if $k != 'modules-list' && $k != 'back'}
                    <a id="desc-{$table}-{if isset($btn.imgclass)}{$btn.imgclass}{else}{$k}{/if}" class="list-toolbar-btn" {if isset($btn.href)}href="{$btn.href}"{/if} {if isset($btn.target) && $btn.target}target="_blank"{/if}{if isset($btn.js) && $btn.js}onclick="{$btn.js}"{/if}>
                        <span title="" data-toggle="tooltip" class="label-tooltip" data-original-title="{$btn.desc}" data-html="true">
                            <i class="process-icon-{if isset($btn.imgclass)}{$btn.imgclass}{else}{$k}{/if} {if isset($btn.class)}{$btn.class}{/if}" ></i>
                        </span>
                    </a>
                {/if}
            {/foreach}
            </span>
    </h3>
{/block}

{block name="input_row"}
    {if $input.type == 'link_blocks'}
        <div class="row">
            <script type="text/javascript">
                var come_from = '{$name_controller}';
                var token = '{$token}';
                var alternate = 1;
            </script>
            {foreach $input.values as $key => $link_blocks_position name='blocksLoop'}
                <div class="col-lg-6">
                    <div class="panel">
                        <div class="panel-heading">
                            {$link_blocks_position.hook_name}
                             <small>{$link_blocks_position.hook_title}</small>
                        </div>
                        <table class="table tableDnD cms" id="link_block_{$link_blocks_position.id_hook}">
                            <thead>
                                <tr class="nodrag nodrop">
                                    <th>{l s='ID' mod='linksmanager'}</th>
                                    <th>{l s='Name of the block' mod='linksmanager'}</th>
                                    <th>{l s='Position' mod='linksmanager'}</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                {foreach $link_blocks_position.blocks as $link_block}
                                    <tr class="{if $key%2}alt_row{else}not_alt_row{/if} row_hover" id="tr_{$link_blocks_position.id_hook}_{$link_block['id_link_block']}_{$link_block['position']}">
                                        <td>{$link_block['id_link_block']}</td>
                                        <td>{$link_block['block_name']}</td>
                                        <td class="center pointer dragHandle" id="td_{$link_blocks_position.id_hook}_{$link_block['id_link_block']}">
                                            <div class="dragGroup">
                                                <div class="positions">
                                                    {$link_block['position'] + 1}
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="btn-group-action">
                                                <div class="btn-group pull-right">
                                                    <a class="btn btn-default" href="{$current}&amp;edit{$identifier}&amp;id_link_block={(int)$link_block['id_link_block']}" title="{l s='Edit' mod='linksmanager'}">
                                                        <i class="icon-edit"></i> {l s='Edit' mod='linksmanager'}
                                                    </a>
                                                    <button class="btn btn-default dropdown-toggle" data-toggle="dropdown">
                                                        <i class="icon-caret-down"></i>&nbsp;
                                                    </button>
                                                    <ul class="dropdown-menu">
                                                    <li>
                                                        <a href="{$current}&amp;delete{$identifier}&amp;id_link_block={(int)$link_block['id_link_block']}" title="{l s='Delete' mod='linksmanager'}">
                                                            <i class="icon-trash"></i> {l s='Delete' mod='linksmanager'}
                                                        </a>
                                                    </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </td>
                                    </tr>
                                {/foreach}
                            </tbody>
                        </table>
                    </div>
                </div>
                {if $smarty.foreach.blocksLoop.index%2}<div class="clearfix"></div>{/if}
            {/foreach}
        </div>


    {elseif $input.type == 'repository_links'}
        {function name="link_visibility" page=[]}
            {strip}
                <div class="form-group">
                    <label class="control-label col-lg-3">
                        {l s='Visible from' mod='linksmanager'}
                    </label>
                    <div class="col-lg-7">
                        <input value="{$page.date_from|default:''|escape:'html':'UTF-8'}" type="datetime-local" class="form-control link-date-from">
                    </div>
                </div>
                <div class="form-group">
                    <label class="control-label col-lg-3">
                        {l s='Visible until' mod='linksmanager'}
                    </label>
                    <div class="col-lg-7">
                        <input value="{$page.date_to|default:''|escape:'html':'UTF-8'}" type="datetime-local" class="form-control link-date-to">
                    </div>
                </div>
                <div class="form-group">
                    <label class="control-label col-lg-3">
                        {l s='Hide for logged-in customers' mod='linksmanager'}
                    </label>
                    <div class="col-lg-7">
                        <select class="link-hide-logged">
                            <option value="0">{l s='No' mod='linksmanager'}</option>
                            <option value="1" {if !empty($page.hide_logged)} selected="selected"{/if}>{l s='Yes' mod='linksmanager'}</option>
                        </select>
                    </div>
                </div>
            {/strip}
        {/function}
        {function name="default_link_lang" page=[]}
            {strip}
                <div class="form-group">
                    <label class="control-label col-lg-3">
                        {l s='Custom title' mod='linksmanager'}
                    </label>
                    {foreach from=$languages item=language}
                        {if $languages|count > 1}
                            <div class="translatable-field lang-{$language.id_lang|escape:'htmlall':'UTF-8'}" {if $language.id_lang != $defaultFormLanguage}style="display:none"{/if}>
                        {/if}
                        <div class="col-lg-7">
                            <input value="{$page.custom_title[$language.id_lang]|default:''}" type="text" class="link-custom-title-{$language.id_lang|escape:'htmlall':'UTF-8'}">
                        </div>
                        {if $languages|count > 1}
                            <div class="col-lg-2">
                                <button type="button" class="btn btn-default dropdown-toggle" tabindex="-1" data-toggle="dropdown">
                                    {$language.iso_code|escape:'htmlall':'UTF-8'}
                                    <span class="caret"></span>
                                </button>
                                <ul class="dropdown-menu">
                                    {foreach from=$languages item=lang}
                                        <li><a href="javascript:hideOtherLanguage({$lang.id_lang|escape:'htmlall':'UTF-8'} );" tabindex="-1">{$lang.name|escape:'html'}</a></li>
                                    {/foreach}
                                </ul>
                            </div>
                        {/if}
                        {if $languages|count > 1}
                            </div>
                        {/if}
                    {/foreach}
                </div>

                <div class="form-group">
                    <label class="control-label col-lg-3">
                        {l s='New window' mod='linksmanager'}
                    </label>
                    <div class="col-lg-7">
                        <select class="link-window">
                            <option value="0">{l s='No' mod='linksmanager'}</option>
                            <option value="1" {if isset($page.window) && $page.window} selected="selected"{/if}>{l s='Yes' mod='linksmanager'}</option>
                        </select>
                    </div>
                </div>
                <div class="form-group">
                    <label class="control-label col-lg-3">
                        {l s='Obfuscate link' mod='linksmanager'}
                    </label>
                    <div class="col-lg-7">
                        <select class="link-obfuscate">
                            <option value="0">{l s='No' mod='linksmanager'}</option>
                            <option value="1" {if isset($page.obfuscate) && $page.obfuscate} selected="selected"{/if}>{l s='Yes' mod='linksmanager'}</option>
                        </select>
                    </div>
                </div>
                {link_visibility page=$page}
            {/strip}
        {/function}
    {function name="cms_tree" nodes=[] depth=0}
    {strip}
    {if $nodes|count}
        {foreach from=$nodes item=node}
            <li data-id="{$node.id_cms_category}" data-type="cms_category" style="margin-left:{math equation="17 * depth" depth=$depth}px" class="cms-category" data-title="{$node.name|escape}">
                <i class="icon-bars js-handle"></i>
                <i class="icon-gears js-configure"></i>
                <span class="item-title js-handle">{$node.name|escape} <small>({l s='cms category' mod='linksmanager'})</small></span>
                <i class="icon-trash js-remove"></i>
                <div class="item-configuration" style="display: none;">
                    {default_link_lang page=[]}
                </div>
            </li>
            {foreach from=$node.pages item=page}
                <li data-id="{$page.id_cms}" data-type="cms_page" data-title="{$page.title|escape}">
                    <i class="icon-bars js-handle" style="--level-depth:{($depth +1)|intval}"></i>
                    <i class="icon-gears js-configure"></i>
                    <span class="item-title js-handle">{$page.title|escape} <small>({l s='cms page' mod='linksmanager'})</small></span>
                    <i class="icon-trash js-remove"></i>
                    <div class="item-configuration" style="display: none;">
                        {default_link_lang page=[]}
                    </div>
                </li>
            {/foreach}
            {if isset($node.children)} {cms_tree nodes=$node.children depth=$depth+1} {/if}
         {/foreach}
    {/if}
    {/strip}
    {/function}

    {function name="category_tree" nodes=[] depth=0}
         {strip}
              {if $nodes|count}
                  {foreach from=$nodes item=node}
                      {if $node.level_depth > 1}
                      <li data-id="{$node.id_category}" data-type="category" data-title="{$node.name|escape}">
                          <i class="icon-bars js-handle" style="--level-depth:{($depth-2)|intval}"></i>
                          <i class="icon-gears js-configure"></i>
                          <span class="item-title js-handle">{$node.name|escape} <small>({l s='category' mod='linksmanager'})</small></span>
                          <i class="icon-trash js-remove"></i>
                          <div class="item-configuration" style="display: none;">
                              {default_link_lang page=[]}
                          </div>
                      </li>
                      {/if}
                      {if isset($node.children)}
                       {category_tree nodes=$node.children depth=$depth+1}
                      {/if}
                  {/foreach}
              {/if}
          {/strip}
    {/function}

    <div class="col-xs-7">
    <div class="panel link-selector link-repository">

        <div class="panel-heading">{$input.label}</div>
        <div class="panel-search">
            <input type="text" class="form-control js-link-repository-search" placeholder="{l s='Filter links' mod='linksmanager'}" />
        </div>

        <div class="panel-group" id="repository-list" role="tablist" aria-multiselectable="true">
            <div class="panel panel-default">
                <div class="panel-heading" role="tab" id="headingCmsPages">
                    <h4 class="panel-title">
                        <a role="button" data-toggle="collapse" data-parent="#repository-list" href="#collapseCmsPages" aria-expanded="true" aria-controls="collapseCmsPages">
                            {l s='Cms pages' mod='linksmanager'}
                        </a>
                    </h4>
                </div>
                <div id="collapseCmsPages" class="panel-collapse collapse in" role="tabpanel" aria-labelledby="headingCmsPages">
                    <div class="panel-body">
                        <ul>
                            {cms_tree nodes=$cms_tree}
                        </ul>
                    </div>
                </div>
            </div>
            <div class="panel panel-default">
                <div class="panel-heading" role="tab" id="headingStaticPages">
                    <h4 class="panel-title">
                        <a role="button" data-toggle="collapse" data-parent="#repository-list" href="#collapseStaticPages" aria-expanded="true" aria-controls="collapseStaticPages">
                            {l s='Static pages' mod='linksmanager'}
                        </a>
                    </h4>
                </div>
                <div id="collapseStaticPages" class="panel-collapse collapse in" role="tabpanel" aria-labelledby="headingStaticPages">
                    <div class="panel-body">
                        <ul>
                            {foreach $static_pages as $static}
                                {foreach $static.pages as $key => $page}
                                    <li data-id="{$page.id_cms}" data-type="static" data-title="{$page.title|escape}">
                                        <i class="icon-bars js-handle"></i>
                                        <i class="icon-gears js-configure"></i>
                                        <span class="item-title js-handle">{$page.title|escape} <small>({l s='static page' mod='linksmanager'})</small></span>
                                        <i class="icon-trash js-remove"></i>
                                        <div class="item-configuration" style="display: none;">
                                            {default_link_lang page=[]}
                                        </div>
                                    </li>
                                {/foreach}
                            {/foreach}
                        </ul>
                    </div>
                </div>
            </div>
            <div class="panel panel-default">
                <div class="panel-heading" role="tab" id="headingCategories">
                    <h4 class="panel-title">
                        <a role="button" data-toggle="collapse" data-parent="#repository-list" href="#collapseCategories" aria-expanded="true" aria-controls="collapseCategories">
                            {l s='Categories' mod='linksmanager'}
                        </a>
                    </h4>
                </div>
                <div id="collapseCategories" class="panel-collapse collapse in" role="tabpanel" aria-labelledby="headingCategories">
                    <div class="panel-body">
                        <ul>
                            {category_tree nodes=$category_tree}
                        </ul>
                    </div>
                </div>
            </div>
            <div class="panel panel-default">
                <div class="panel-heading" role="tab" id="headingManufacturers">
                    <h4 class="panel-title">
                        <a role="button" data-toggle="collapse" data-parent="#repository-list" href="#collapseManufacturers" aria-expanded="true" aria-controls="collapseManufacturers">
                            {l s='Manufacturers' mod='linksmanager'}
                        </a>
                    </h4>
                </div>
                <div id="collapseManufacturers" class="panel-collapse collapse in" role="tabpanel" aria-labelledby="headingManufacturers">
                    <div class="panel-body">
                        <ul>
                            {foreach $manufacturers as $manufacturer}

                                <li data-id="{$manufacturer.id_manufacturer}" data-type="manufacturer" data-title="{$manufacturer.name|escape}">
                                    <i class="icon-bars js-handle"></i>
                                    <i class="icon-gears js-configure"></i>
                                    <span class="item-title js-handle">{$manufacturer.name|escape} <small>({l s='manufacturer' mod='linksmanager'})</small></span>
                                    <i class="icon-trash js-remove"></i>
                                    <div class="item-configuration" style="display: none;">
                                        {default_link_lang page=[]}
                                    </div>
                                </li>
                            {/foreach}
                        </ul>
                    </div>
                </div>
            </div>
        </div>
        {*<ul id="repository-list">



          <li class="list-subtitle">{l s='Cms pages' mod='linksmanager'}</li>
          {cms_tree nodes=$cms_tree}

          <li class="list-subtitle">{l s='Static pages' mod='linksmanager'}</li>
          {foreach $static_pages as $static}
            {foreach $static.pages as $key => $page}
              <li data-id="{$page.id_cms}" data-type="static"><span class="drag-handle">&#9776;</span>{$page.title|escape} <small>({l s='static page' mod='linksmanager'})</small> <i class="icon-trash js-remove "></i></li>
          {/foreach}
          {/foreach}
            <li class="list-subtitle">{l s='Manufacturers' mod='linksmanager'}</li>


            <li class="list-subtitle">{l s='Categories' mod='linksmanager'}</li>

                {category_tree nodes=$category_tree}

        </ul>*}
    </div>
    </div>

    <script type="text/javascript">
        (function($) {
            $(document).ready(function() {
                var $searchInput = $('.js-link-repository-search');
                if (!$searchInput.length) {
                    return;
                }

                $searchInput.on('keyup', function() {
                    var query = $(this).val().toLowerCase();

                    // Filter all repository items (cms, static, categories, manufacturers)
                    $('.link-repository ul li').each(function() {
                        var text = $(this).text().toLowerCase();
                        if (!query.length || text.indexOf(query) !== -1) {
                            $(this).show();
                        } else {
                            $(this).hide();
                        }
                    });
                });
            });
        })(jQuery);
    </script>

    {elseif $input.type == 'selected_links'}
    <input type="hidden" name="content" id="selected-links" value="">

    {function name="custom_link_lang" page=[]}
    {strip}
    <div class="form-group">
        <label class="control-label col-lg-3">
            {l s='Title' mod='linksmanager'}
        </label>
        {foreach from=$languages item=language}
        {if $languages|count > 1}
        <div class="translatable-field lang-{$language.id_lang|escape:'htmlall':'UTF-8'}" {if $language.id_lang != $defaultFormLanguage}style="display:none"{/if}>
            {/if}
            <div class="col-lg-7">
                <input value="{$page.title[$language.id_lang]}" type="text" class="link-title-{$language.id_lang|escape:'htmlall':'UTF-8'}">
            </div>
            {if $languages|count > 1}
            <div class="col-lg-2">
                <button type="button" class="btn btn-default dropdown-toggle" tabindex="-1" data-toggle="dropdown">
                    {$language.iso_code|escape:'htmlall':'UTF-8'}
                    <span class="caret"></span>
                </button>
                <ul class="dropdown-menu">
                    {foreach from=$languages item=lang}
                    <li><a href="javascript:hideOtherLanguage({$lang.id_lang|escape:'htmlall':'UTF-8'} );" tabindex="-1">{$lang.name|escape:'html'}</a></li>
                    {/foreach}
                </ul>
            </div>
            {/if}
            {if $languages|count > 1}
        </div>
        {/if}
        {/foreach}
    </div>

    <div class="form-group">
        <label class="control-label col-lg-3">
            {l s='Url' mod='linksmanager'}
        </label>
        {foreach from=$languages item=language}
        {if $languages|count > 1}
        <div class="translatable-field lang-{$language.id_lang|escape:'htmlall':'UTF-8'}" {if $language.id_lang != $defaultFormLanguage}style="display:none"{/if}>
            {/if}
            <div class="col-lg-7">
                <input value="{$page.url[$language.id_lang]}" type="text" class="link-url-{$language.id_lang|escape:'htmlall':'UTF-8'}">
                <p class="help-block">{l s='Put absolute url with http:// or https:// prefix' mod='linksmanager'}</p>
            </div>
            {if $languages|count > 1}
            <div class="col-lg-2">
                <button type="button" class="btn btn-default dropdown-toggle" tabindex="-1" data-toggle="dropdown">
                    {$language.iso_code|escape:'htmlall':'UTF-8'}
                    <span class="caret"></span>
                </button>
                <ul class="dropdown-menu">
                    {foreach from=$languages item=lang}
                    <li><a href="javascript:hideOtherLanguage({$lang.id_lang|escape:'htmlall':'UTF-8'} );" tabindex="-1">{$lang.name|escape:'html'}</a></li>
                    {/foreach}
                </ul>
            </div>
            {/if}
            {if $languages|count > 1}
        </div>
        {/if}
        {/foreach}

    </div>
        <div class="form-group">
            <label class="control-label col-lg-3">
                {l s='New window' mod='linksmanager'}
            </label>
            <div class="col-lg-7">
                <select class="link-window">
                    <option value="0">{l s='No' mod='linksmanager'}</option>
                    <option value="1" {if isset($page.window) && $page.window} selected="selected"{/if}>{l s='Yes' mod='linksmanager'}</option>
                </select>
            </div>
        </div>

        <div class="form-group">
            <label class="control-label col-lg-3">
                {l s='Obfuscate link' mod='linksmanager'}
            </label>
            <div class="col-lg-7">
                <select class="link-obfuscate">
                    <option value="0">{l s='No' mod='linksmanager'}</option>
                    <option value="1" {if isset($page.obfuscate) && $page.obfuscate} selected="selected"{/if}>{l s='Yes' mod='linksmanager'}</option>
                </select>
            </div>
        </div>
        {link_visibility page=$page}
    {/strip}
    {/function}



    <div class="col-xs-5">
    <div class="panel link-selector">
        <div class="panel-heading">{$input.label}</div>
        <div class="drag-info">{l s='Drag&drop links below from repository' mod='linksmanager'}</div>
        <ul id="selected-list">
        {foreach $selected_links as $page}
            {if ($page.type == 'custom')}
                <li data-type="{$page.type}">
                    <i class="icon-bars js-handle"></i>
                    <i class="icon-gears js-configure"></i>
                    <span class="item-title js-handle">{$page.title[1]} <small>({l s='custom link' mod='linksmanager'})</small></span>
                    <i class="icon-trash js-remove"></i>
                    <div class="item-configuration" style="display: none">
                        {custom_link_lang page=$page}
                    </div>

                </li>
            {else}
                {if isset($page.data.title)}
                <li data-type="{$page.type}" data-id="{$page.id}">
                    <i class="icon-bars js-handle"></i>
                    <i class="icon-gears js-configure"></i>
                    <span class="item-title js-handle">{$page.data.title|escape} <small>{if ($page.type == 'static')}({l s='static page' mod='linksmanager'}){/if} {if ($page.type == 'cms_category')}({l s='cms category' mod='linksmanager'}){/if} {if ($page.type == 'cms_page')}({l s='cms page' mod='linksmanager'}){/if}</small></span>
                    <i class="icon-trash js-remove"></i>
                    <div class="item-configuration" style="display: none">
                        {default_link_lang page=$page}
                    </div>
                </li>
                {/if}
            {/if}
        {/foreach}
        </ul>
        <div class="drag-info">{l s='Or add custom link' mod='linksmanager'}</div>
        <div id="custom-links-panel">
            <div class="form-group">
                <label class="control-label col-lg-3">
                    {l s='Title' mod='linksmanager'}
                </label>
                {foreach from=$languages item=language}
                    {if $languages|count > 1}
                        <div class="translatable-field lang-{$language.id_lang|escape:'htmlall':'UTF-8'}" {if $language.id_lang != $defaultFormLanguage}style="display:none"{/if}>
                    {/if}
                    <div class="col-lg-7">
                        <input value="" type="text" class="link-title-{$language.id_lang|escape:'htmlall':'UTF-8'}">
                    </div>
                    {if $languages|count > 1}
                        <div class="col-lg-2">
                            <button type="button" class="btn btn-default dropdown-toggle" tabindex="-1" data-toggle="dropdown">
                                {$language.iso_code|escape:'htmlall':'UTF-8'}
                                <span class="caret"></span>
                            </button>
                            <ul class="dropdown-menu">
                                {foreach from=$languages item=lang}
                                    <li><a href="javascript:hideOtherLanguage({$lang.id_lang|escape:'htmlall':'UTF-8'} );" tabindex="-1">{$lang.name|escape:'html'}</a></li>
                                {/foreach}
                            </ul>
                        </div>
                    {/if}
                    {if $languages|count > 1}
                        </div>
                    {/if}
                {/foreach}
            </div>

            <div class="form-group">
                <label class="control-label col-lg-3">
                    {l s='Url' mod='linksmanager'}
                </label>
                {foreach from=$languages item=language}
                    {if $languages|count > 1}
                        <div class="translatable-field lang-{$language.id_lang|escape:'htmlall':'UTF-8'}" {if $language.id_lang != $defaultFormLanguage}style="display:none"{/if}>
                    {/if}
                    <div class="col-lg-7">
                        <input value="" type="text" class="link-url-{$language.id_lang|escape:'htmlall':'UTF-8'}">
                        <p class="help-block">{l s='Put absolute url with http:// or https:// prefix' mod='linksmanager'}</p>
                    </div>
                    {if $languages|count > 1}
                        <div class="col-lg-2">
                            <button type="button" class="btn btn-default dropdown-toggle" tabindex="-1" data-toggle="dropdown">
                                {$language.iso_code|escape:'htmlall':'UTF-8'}
                                <span class="caret"></span>
                            </button>
                            <ul class="dropdown-menu">
                                {foreach from=$languages item=lang}
                                    <li><a href="javascript:hideOtherLanguage({$lang.id_lang|escape:'htmlall':'UTF-8'} );" tabindex="-1">{$lang.name|escape:'html'}</a></li>
                                {/foreach}
                            </ul>
                        </div>
                    {/if}
                    {if $languages|count > 1}
                        </div>
                    {/if}
                {/foreach}

            </div>
            <div class="form-group">
                <label class="control-label col-lg-3">
                    {l s='New window' mod='linksmanager'}
                </label>
                <div class="col-lg-7">
                    <select class="link-window">
                        <option value="0">{l s='No' mod='linksmanager'}</option>
                        <option value="1">{l s='Yes' mod='linksmanager'}</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label class="control-label col-lg-3">
                    {l s='Obfuscate link' mod='linksmanager'}
                </label>
                <div class="col-lg-7">
                    <select class="link-obfuscate">
                        <option value="0">{l s='No' mod='linksmanager'}</option>
                        <option value="1" {if isset($page.obfuscate) && $page.obfuscate} selected="selected"{/if}>{l s='Yes' mod='linksmanager'}</option>
                    </select>
                </div>
            </div>
            {link_visibility page=[]}
        </div>

        <button type="button" id="add-custom-link" class="btn btn-default btn-lg">
            <i class="icon-plus"></i> {l s='Add' mod='linksmanager'}
        </button>
    </div>
    </div>
    <div class="clearfix"></div>

    {else}
        {$smarty.block.parent}
    {/if}
{/block}



