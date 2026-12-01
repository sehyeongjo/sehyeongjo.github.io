<template>
  <div class="nav-column">
    <div v-if="contents.name" class="title has-text-centered">
      {{ contents.name }}
    </div>
    <img
      v-if="contents.image"
      class="profile"
      :src="contents.image"
    />
    <vue-markdown
      v-if="contents.shortcontact"
      class="content has-text-centered"
      :source="contents.shortcontact"
    ></vue-markdown>
  </div>
</template>

<script>
import VueMarkdown from 'vue-markdown';
export default {
  name: 'nav-column',
  props: [
    'contents',
  ],
  components: {
    VueMarkdown,
  },
};
</script>

<style lang="scss" scoped>
  .profile {
    display: block;
    border-radius: 50%;
    margin: 3rem auto;
    width: 70%;
    max-width: 250px;
    height: auto;
  }
</style>
