// define your only data structure here, you may define hashtable, buckets,
// elements, etc...
#include <stdlib.h>

struct element
{
    int key;
    int value;
    struct element* next;
};

struct bucket
{
    struct element* head;
};

struct hashtable
{
    struct bucket* buckets;
    int size;
};


void *initializer(int size) {
    struct bucket* buckets = (struct bucket*) malloc(size * sizeof(struct bucket));
    struct hashtable* h = (struct hashtable*) malloc(size * sizeof(struct bucket) + sizeof(int));
    h->size = size;
    h->buckets = buckets;
    return h;
}

void insert(void *hashtable, int size, int key, int value) {
    if (hashtable == NULL) {
        return;
    }
    struct hashtable* h = (struct hashtable*) hashtable;
    int i = key % size;
    struct element* b = h->buckets[i].head;
    if (b == NULL) {
        b = (struct element*) malloc(2 * sizeof(int) + sizeof(struct element*));
        b->key = key;
        b->value = value;
        h->buckets[i].head = b;
        return;
    }
    if (b->key == key) {
        b->value = value;
        return;
    }
    while (b->next != NULL) {
        b = b->next;
        if (b->key == key) {
            b->value = value;
            return;
        }
    }
    b->next = (struct element*) malloc(2 * sizeof(int) + sizeof(struct element*));
    b->next->key = key;
    b->next->value = value;
}

void delete(void *hashtable, int size, int key) {
    if (hashtable == NULL) {
        return;
    }
    struct hashtable* h = (struct hashtable*) hashtable;
    int i = key % size;
    struct element* b = h->buckets[i].head;
    if (b != NULL) {
        if (b->key == key) {
            h->buckets[i].head = NULL;
            free(b);
            return;
        }
        while (b->next != NULL) {
            if (b->next->key == key) {
                struct element* tmp = b->next;
                b->next = tmp->next;
                free(tmp);
                return;
            }
            b = b->next;
        }
    }
}

void *search(void *hashtable, int size, int key) {
    if (hashtable == NULL) {
        return NULL;
    }
    struct hashtable* h = (struct hashtable*) hashtable;
    int i = key % size;
    struct element* b = h->buckets[i].head;
    while (1) {
        if (b == NULL || b->key == key) {
            return b;
        }
        b = b->next;
    }
}

int getValue(void *element) {
    if (element == NULL) {
        return __INT_MAX__;
    }
    struct element* b = (struct element*) element;
    return b->value;
}

void freeHashtable(void *hashtable, int size) {
    if (hashtable == NULL) {
        return;
    }
    struct hashtable* h = (struct hashtable*) hashtable;
    for (int i = 0; i < size; i++) {
        struct element* b = h->buckets[i].head;
        while (b != NULL) {
            struct element* tmp = b->next;
            free(b);
            b = tmp;
        }
    }
    free(h->buckets);
    free(h);
}
